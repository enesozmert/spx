#include "spx_internal.h"

static const char	*spx_yes_no(int flag)
{
	if (flag)
		return ("yes");
	return ("no");
}

static const char	*spx_mode_name(const t_spx_options *options)
{
	if (options->reverse)
		return ("dec");
	return ("enc");
}

void	spx_print_plan(const t_spx_options *options)
{
	printf("command: %s\n", spx_mode_name(options));
	printf("input: %s\n", options->input_path);
	printf("output: %s\n", options->output_path);
	printf("seed: %u\n", options->seed);
	printf("block_size: %zu\n", options->block_size);
	printf("dry_run: %s\n", spx_yes_no(options->dry_run));
	printf("range_enabled: %s\n", spx_yes_no(options->has_range));
	printf("range_offset: %zu\n", options->range_offset);
	printf("range_length: %zu\n", options->range_length);
	if (options->manifest_path != NULL)
		printf("manifest: %s\n", options->manifest_path);
	printf("backend: %s\n", spx_build_backend());
	printf("threads: %d\n", spx_thread_count());
}

static int	spx_write_text_line(FILE *stream, const char *key,
		const char *value)
{
	if (fprintf(stream, "%s=%s\n", key, value) < 0)
		return (0);
	return (1);
}

static int	spx_write_size_line(FILE *stream, const char *key, size_t value)
{
	if (fprintf(stream, "%s=%zu\n", key, value) < 0)
		return (0);
	return (1);
}

static int	spx_write_manifest_body(FILE *stream,
		const t_spx_options *options)
{
	if (!spx_write_text_line(stream, "spx_version", SPX_VERSION_STRING))
		return (0);
	if (!spx_write_text_line(stream, "command", spx_mode_name(options)))
		return (0);
	if (!spx_write_text_line(stream, "input", options->input_path))
		return (0);
	if (!spx_write_text_line(stream, "output", options->output_path))
		return (0);
	if (fprintf(stream, "seed=%u\n", options->seed) < 0)
		return (0);
	if (!spx_write_size_line(stream, "block_size", options->block_size))
		return (0);
	if (!spx_write_text_line(stream, "dry_run", spx_yes_no(options->dry_run)))
		return (0);
	if (!spx_write_text_line(stream, "range_enabled",
			spx_yes_no(options->has_range)))
		return (0);
	if (!spx_write_size_line(stream, "range_offset", options->range_offset))
		return (0);
	if (!spx_write_size_line(stream, "range_length", options->range_length))
		return (0);
	if (!spx_write_text_line(stream, "backend", spx_build_backend()))
		return (0);
	if (fprintf(stream, "threads=%d\n", spx_thread_count()) < 0)
		return (0);
	return (1);
}

int	spx_write_manifest(const t_spx_options *options)
{
	FILE	*stream;
	int		status;

	stream = fopen(options->manifest_path, "w");
	if (stream == NULL)
	{
		perror(options->manifest_path);
		return (0);
	}
	status = spx_write_manifest_body(stream, options);
	if (fclose(stream) != 0)
	{
		perror(options->manifest_path);
		return (0);
	}
	return (status);
}
