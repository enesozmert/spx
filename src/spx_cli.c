#include "spx_internal.h"

static int	spx_run_preview(const t_spx_options *options)
{
	spx_print_plan(options);
	if (options->manifest_path != NULL && !spx_write_manifest(options))
		return (1);
	return (0);
}

int	spx_execute(const t_spx_options *options)
{
	if (options->command == SPX_COMMAND_HELP)
	{
		spx_print_usage(options->program_name);
		return (0);
	}
	if (options->command == SPX_COMMAND_VERSION)
	{
		spx_print_version();
		return (0);
	}
	if (options->command == SPX_COMMAND_INFO)
	{
		spx_print_info();
		return (0);
	}
	if (options->command == SPX_COMMAND_IMAGE)
		return (spx_process_image(options));
	if (options->command == SPX_COMMAND_VIDEO)
		return (spx_process_video(options));
	if (options->dry_run)
		return (spx_run_preview(options));
	if (spx_process_file(options) != 0)
		return (1);
	if (options->manifest_path != NULL && !spx_write_manifest(options))
		return (1);
	return (0);
}

int	spx_run(int argc, char **argv)
{
	t_spx_options	options;

	if (!spx_parse_args(argc, argv, &options))
		return (1);
	return (spx_execute(&options));
}
