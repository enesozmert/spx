#include "spx.h"
#include <stdio.h>

#ifdef SPX_HAS_OPENMP
# include <omp.h>
#endif

const char	*spx_build_backend(void)
{
#ifdef SPX_HAS_OPENMP
	return ("openmp");
#else
	return ("single-thread");
#endif
}

int	spx_thread_count(void)
{
#ifdef SPX_HAS_OPENMP
	return (omp_get_max_threads());
#else
	return (1);
#endif
}

void	spx_print_info(void)
{
	printf("spx %s\n", SPX_VERSION_STRING);
	printf("backend: %s\n", spx_build_backend());
	printf("threads: %d\n", spx_thread_count());
	printf("default_block_size: %lu\n",
		(unsigned long)SPX_DEFAULT_BLOCK_SIZE);
	printf("target_buffer_size: %lu\n",
		(unsigned long)SPX_TARGET_BUFFER_SIZE);
}
