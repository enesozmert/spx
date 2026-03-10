#include "spx_internal.h"

#ifdef SPX_HAS_OPENMP
# include <omp.h>
#endif

static size_t	spx_block_shift(const t_spx_job *job, size_t index,
		size_t length)
{
	size_t	shift;

	shift = spx_shift_for_block(job->seed, job->global_index + index, length);
	if (job->reverse == 0)
		return (shift);
	return ((length - shift) % length);
}

static void	spx_process_one_block(t_spx_job *job, size_t index,
		size_t length)
{
	size_t	offset;
	size_t	shift;

	offset = index * job->block_size;
	shift = spx_block_shift(job, index, length);
	spx_rotate_block(job->buffer, offset, length, shift);
}

void	spx_process_full_blocks(t_spx_job *job)
{
	size_t	index;

#ifdef SPX_HAS_OPENMP
# pragma omp parallel private(index)
	{
		index = (size_t)omp_get_thread_num();
		while (index < job->block_count)
		{
			spx_process_one_block(job, index, job->block_size);
			index += (size_t)omp_get_num_threads();
		}
	}
#else
	index = 0;
	while (index < job->block_count)
	{
		spx_process_one_block(job, index, job->block_size);
		index++;
	}
#endif
}

void	spx_process_tail(t_spx_job *job)
{
	size_t	offset;
	size_t	shift;

	if (job->remainder_size <= 1)
		return ;
	offset = job->block_count * job->block_size;
	shift = spx_block_shift(job, job->block_count, job->remainder_size);
	spx_rotate_block(job->buffer, offset, job->remainder_size, shift);
}
