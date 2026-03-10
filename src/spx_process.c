#include "spx_internal.h"

size_t	spx_aligned_buffer_size(size_t block_size)
{
	size_t	buffer_size;

	buffer_size = SPX_TARGET_BUFFER_SIZE / block_size;
	buffer_size *= block_size;
	if (buffer_size == 0)
		buffer_size = block_size;
	return (buffer_size);
}

static int	spx_flush_chunk(FILE *output, unsigned char *buffer,
		size_t bytes_read)
{
	if (fwrite(buffer, 1, bytes_read, output) != bytes_read)
	{
		perror("write");
		return (0);
	}
	return (1);
}

static size_t	spx_min_size(size_t left, size_t right)
{
	if (left < right)
		return (left);
	return (right);
}

static int	spx_copy_until(FILE *input, FILE *output, unsigned char *buffer,
		size_t buffer_size, size_t *remaining)
{
	size_t	bytes_read;
	size_t	chunk_size;

	while (*remaining > 0)
	{
		chunk_size = spx_min_size(buffer_size, *remaining);
		bytes_read = fread(buffer, 1, chunk_size, input);
		if (bytes_read == 0)
			break ;
		if (!spx_flush_chunk(output, buffer, bytes_read))
			return (0);
		*remaining -= bytes_read;
		if (bytes_read < chunk_size)
			break ;
	}
	if (ferror(input))
	{
		perror("read");
		return (0);
	}
	return (1);
}

static int	spx_copy_remaining(FILE *input, FILE *output,
		unsigned char *buffer, size_t buffer_size)
{
	size_t	bytes_read;

	bytes_read = fread(buffer, 1, buffer_size, input);
	while (bytes_read > 0)
	{
		if (!spx_flush_chunk(output, buffer, bytes_read))
			return (0);
		bytes_read = fread(buffer, 1, buffer_size, input);
	}
	if (ferror(input))
	{
		perror("read");
		return (0);
	}
	return (1);
}

static int	spx_transform_range(FILE *input, FILE *output,
		const t_spx_options *options, unsigned char *buffer)
{
	size_t	buffer_size;
	size_t	bytes_read;
	size_t	chunk_size;
	size_t	remaining;
	size_t	global_index;

	buffer_size = spx_aligned_buffer_size(options->block_size);
	remaining = options->range_offset;
	if (!spx_copy_until(input, output, buffer, buffer_size, &remaining))
		return (0);
	if (remaining != 0)
		return (1);
	remaining = options->range_length;
	global_index = 0;
	while (remaining > 0)
	{
		chunk_size = spx_min_size(buffer_size, remaining);
		bytes_read = fread(buffer, 1, chunk_size, input);
		if (bytes_read == 0)
			break ;
		spx_transform_chunk(buffer, bytes_read, options, global_index);
		if (!spx_flush_chunk(output, buffer, bytes_read))
			return (0);
		global_index = spx_advance_block_index(global_index,
				bytes_read, options->block_size);
		remaining -= bytes_read;
		if (bytes_read < chunk_size)
			break ;
	}
	if (ferror(input))
	{
		perror("read");
		return (0);
	}
	return (spx_copy_remaining(input, output, buffer, buffer_size));
}

int	spx_run_streams(FILE *input, FILE *output,
		const t_spx_options *options, unsigned char *buffer)
{
	size_t		buffer_size;
	size_t		bytes_read;
	size_t		global_index;

	if (options->has_range)
		return (spx_transform_range(input, output, options, buffer));
	buffer_size = spx_aligned_buffer_size(options->block_size);
	global_index = 0;
	bytes_read = fread(buffer, 1, buffer_size, input);
	while (bytes_read > 0)
	{
		spx_transform_chunk(buffer, bytes_read, options, global_index);
		if (!spx_flush_chunk(output, buffer, bytes_read))
			return (0);
		global_index = spx_advance_block_index(global_index,
				bytes_read, options->block_size);
		bytes_read = fread(buffer, 1, buffer_size, input);
	}
	if (ferror(input))
	{
		perror("read");
		return (0);
	}
	return (1);
}
