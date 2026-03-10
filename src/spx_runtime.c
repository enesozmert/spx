#include "spx_internal.h"
#include <stdlib.h>

static FILE	*spx_open_stream(const char *path, const char *mode)
{
	FILE	*stream;

	stream = fopen(path, mode);
	if (stream == NULL)
		perror(path);
	return (stream);
}

static unsigned char	*spx_allocate_buffer(size_t block_size)
{
	size_t	buffer_size;

	buffer_size = spx_aligned_buffer_size(block_size);
	return ((unsigned char *)malloc(buffer_size));
}

static int	spx_open_io(FILE **input, FILE **output,
		const t_spx_options *options)
{
	*input = spx_open_stream(options->input_path, "rb");
	if (*input == NULL)
		return (0);
	*output = spx_open_stream(options->output_path, "wb");
	if (*output == NULL)
	{
		fclose(*input);
		return (0);
	}
	return (1);
}

static int	spx_check_buffer(FILE *input, FILE *output,
		unsigned char *buffer)
{
	if (buffer != NULL)
		return (1);
	fclose(input);
	fclose(output);
	fprintf(stderr, "Error: malloc failed.\n");
	return (0);
}

int	spx_process_file(const t_spx_options *options)
{
	FILE			*input;
	FILE			*output;
	unsigned char	*buffer;
	int				status;

	if (!spx_validate_io_paths(options))
		return (1);
	if (!spx_open_io(&input, &output, options))
		return (1);
	buffer = spx_allocate_buffer(options->block_size);
	if (!spx_check_buffer(input, output, buffer))
		return (1);
	printf("spx backend: %s (%d thread)\n", spx_build_backend(),
		spx_thread_count());
	status = spx_run_streams(input, output, options, buffer);
	free(buffer);
	fclose(input);
	fclose(output);
	if (!status)
		return (1);
	return (0);
}
