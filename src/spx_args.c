#include "spx_internal.h"
#include <stdio.h>
#include <string.h>

static void	spx_init_options(t_spx_options *options, const char *program_name)
{
	options->program_name = program_name;
	options->input_path = NULL;
	options->output_path = NULL;
	options->manifest_path = NULL;
	options->seed = 0;
	options->block_size = SPX_DEFAULT_BLOCK_SIZE;
	options->image_cell_size = 2;
	options->video_cell_size = 2;
	options->range_offset = 0;
	options->range_length = 0;
	options->has_range = 0;
	options->command = 0;
	options->dry_run = 0;
	options->reverse = 0;
}

static int	spx_assign_required(char **argv, t_spx_options *options)
{
	if (!spx_match_mode(argv[1], &options->reverse))
		return (0);
	options->input_path = argv[2];
	options->output_path = argv[3];
	if (!spx_parse_seed(argv[4], &options->seed))
		return (0);
	return (1);
}

static void	spx_print_usage_to(FILE *stream, const char *program_name)
{
	fprintf(stream, "Usage: %s <enc|dec> <input> <output> <seed> [block]\n",
		program_name);
	fprintf(stream,
		"       %s <enc|dec> <input> <output> <seed> [block] --offset <n> ",
		program_name);
	fprintf(stream, "--length <n>\n");
	fprintf(stream,
		"       %s <enc|dec> <input> <output> <seed> [block] [options]\n",
		program_name);
	fprintf(stream, "       %s --image <input> <output> [cell]\n",
		program_name);
	fprintf(stream, "       %s --video <input> <output> [cell]\n",
		program_name);
	fprintf(stream, "Options: --offset <n> --length <n> --dry-run ");
	fprintf(stream, "--manifest <path>\n");
	fprintf(stream, "       %s <help|-h|--help>\n", program_name);
	fprintf(stream, "       %s <version|--version>\n", program_name);
	fprintf(stream, "       %s <info|--info>\n", program_name);
	fprintf(stream, "Example: %s enc video.mp4 video.spx 1071 4096\n",
		program_name);
	fprintf(stream, "Backend: %s (%d thread)\n", spx_build_backend(),
		spx_thread_count());
}

static int	spx_parse_meta_command(int argc, char **argv, t_spx_options *options)
{
	if (argc != 2)
		return (0);
	if (spx_is_help_arg(argv[1]))
	{
		options->command = SPX_COMMAND_HELP;
		return (1);
	}
	if (spx_is_version_arg(argv[1]))
	{
		options->command = SPX_COMMAND_VERSION;
		return (1);
	}
	if (spx_is_info_arg(argv[1]))
	{
		options->command = SPX_COMMAND_INFO;
		return (1);
	}
	return (0);
}

static int	spx_parse_image_args(int argc, char **argv, t_spx_options *options)
{
	size_t	*cell_size;
	int		command;

	cell_size = &options->image_cell_size;
	command = SPX_COMMAND_IMAGE;
	if (strcmp(argv[1], "--video") == 0)
	{
		cell_size = &options->video_cell_size;
		command = SPX_COMMAND_VIDEO;
	}
	if (argc == 3 && spx_is_help_arg(argv[2]))
	{
		options->command = SPX_COMMAND_HELP;
		return (1);
	}
	if (argc < 4 || argc > 5)
		return (spx_print_usage_to(stderr, argv[0]), 0);
	options->input_path = argv[2];
	options->output_path = argv[3];
	if (argc == 5 && (!spx_parse_size_value(argv[4], cell_size)
			|| *cell_size == 0))
		return (fprintf(stderr,
				"Error: cell size must be a decimal value >= 1.\n"), 0);
	options->command = command;
	return (1);
}

static int	spx_parse_range_pair(char **argv, int argc, int *index,
		t_spx_options *options, int *saw_offset)
{
	if (*index + 1 >= argc)
		return (fprintf(stderr,
				"Error: --offset requires a decimal value.\n"), 0);
	if (!spx_parse_size_value(argv[*index + 1], &options->range_offset))
		return (fprintf(stderr,
				"Error: range values must be decimal numbers.\n"), 0);
	*saw_offset = 1;
	*index += 2;
	return (1);
}

static int	spx_parse_range_length(char **argv, int argc, int *index,
		t_spx_options *options, int *saw_length)
{
	if (*index + 1 >= argc)
		return (fprintf(stderr,
				"Error: --length requires a decimal value.\n"), 0);
	if (!spx_parse_size_value(argv[*index + 1], &options->range_length))
		return (fprintf(stderr,
				"Error: range values must be decimal numbers.\n"), 0);
	*saw_length = 1;
	*index += 2;
	return (1);
}

static int	spx_parse_manifest_path(char **argv, int argc, int *index,
		t_spx_options *options)
{
	if (*index + 1 >= argc)
		return (fprintf(stderr,
				"Error: --manifest requires a path.\n"), 0);
	options->manifest_path = argv[*index + 1];
	*index += 2;
	return (1);
}

static int	spx_parse_optional_token(char **argv, int argc, int *index,
		t_spx_options *options, int *saw_offset, int *saw_length)
{
	if (strcmp(argv[*index], "--offset") == 0)
		return (spx_parse_range_pair(argv, argc, index, options, saw_offset));
	if (strcmp(argv[*index], "--length") == 0)
		return (spx_parse_range_length(argv, argc, index, options, saw_length));
	if (strcmp(argv[*index], "--dry-run") == 0)
	{
		options->dry_run = 1;
		*index += 1;
		return (1);
	}
	if (strcmp(argv[*index], "--manifest") == 0)
		return (spx_parse_manifest_path(argv, argc, index, options));
	return (fprintf(stderr, "Error: invalid optional arguments.\n"), 0);
}

static int	spx_parse_optional_range(char **argv, int argc, int index,
		t_spx_options *options)
{
	int	saw_offset;
	int	saw_length;

	saw_offset = 0;
	saw_length = 0;
	while (index < argc)
	{
		if (!spx_parse_optional_token(argv, argc, &index, options,
				&saw_offset, &saw_length))
			return (0);
	}
	if (saw_offset != saw_length)
		return (fprintf(stderr,
				"Error: --offset and --length must be used together.\n"), 0);
	if (saw_offset && saw_length)
		options->has_range = 1;
	return (1);
}

static int	spx_parse_optional_args(int argc, char **argv,
		t_spx_options *options)
{
	int	index;

	index = 5;
	if (index < argc && argv[index][0] != '-')
	{
		if (!spx_parse_block_size(argv[index], &options->block_size))
		{
			fprintf(stderr, "Error: block size must be a decimal value >= 2.\n");
			return (0);
		}
		index++;
	}
	return (spx_parse_optional_range(argv, argc, index, options));
}

void	spx_print_usage(const char *program_name)
{
	spx_print_usage_to(stdout, program_name);
}

void	spx_print_version(void)
{
	printf("spx %s\n", SPX_VERSION_STRING);
}

int	spx_parse_args(int argc, char **argv, t_spx_options *options)
{
	spx_init_options(options, argv[0]);
	if (spx_parse_meta_command(argc, argv, options))
		return (1);
	if (argc >= 2 && (strcmp(argv[1], "--image") == 0
			|| strcmp(argv[1], "--video") == 0))
		return (spx_parse_image_args(argc, argv, options));
	if (argc < 5)
	{
		spx_print_usage_to(stderr, argv[0]);
		return (0);
	}
	if (!spx_assign_required(argv, options))
	{
		fprintf(stderr, "Error: invalid mode or seed value.\n");
		spx_print_usage_to(stderr, argv[0]);
		return (0);
	}
	if (!spx_parse_optional_args(argc, argv, options))
	{
		spx_print_usage_to(stderr, argv[0]);
		return (0);
	}
	options->command = SPX_COMMAND_PROCESS;
	return (1);
}
