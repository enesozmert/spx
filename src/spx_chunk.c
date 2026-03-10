#include "spx_internal.h"

static void	spx_fill_job(t_spx_job *job, const t_spx_options *options,
		size_t bytes_read, size_t global_index)
{
	job->buffer = NULL;
	job->block_count = bytes_read / options->block_size;
	job->remainder_size = bytes_read % options->block_size;
	job->global_index = global_index;
	job->seed = options->seed;
	job->block_size = options->block_size;
	job->reverse = options->reverse;
}

void	spx_transform_chunk(unsigned char *buffer, size_t bytes_read,
		const t_spx_options *options, size_t global_index)
{
	t_spx_job	job;

	spx_fill_job(&job, options, bytes_read, global_index);
	job.buffer = buffer;
	spx_process_full_blocks(&job);
	spx_process_tail(&job);
}

size_t	spx_advance_block_index(size_t global_index, size_t bytes_read,
		size_t block_size)
{
	size_t	block_count;

	block_count = bytes_read / block_size;
	if (bytes_read % block_size != 0)
		block_count++;
	return (global_index + block_count);
}
