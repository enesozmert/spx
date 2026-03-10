#ifndef SPX_INTERNAL_H
# define SPX_INTERNAL_H

# include "spx.h"
# include <stdio.h>

typedef struct s_spx_job
{
	unsigned char	*buffer;
	size_t			block_count;
	size_t			remainder_size;
	size_t			global_index;
	uint32_t		seed;
	size_t			block_size;
	int				reverse;
}	t_spx_job;

int		spx_is_help_arg(const char *arg);
int		spx_is_version_arg(const char *arg);
int		spx_is_info_arg(const char *arg);
int		spx_match_mode(const char *arg, int *reverse);
int		spx_parse_seed(const char *arg, uint32_t *seed);
int		spx_parse_block_size(const char *arg, size_t *block_size);
int		spx_parse_size_value(const char *arg, size_t *value);
int		spx_validate_io_paths(const t_spx_options *options);
int		spx_process_image(const t_spx_options *options);
int		spx_process_video(const t_spx_options *options);
int		spx_run_streams(FILE *input, FILE *output,
			const t_spx_options *options, unsigned char *buffer);
int		spx_write_manifest(const t_spx_options *options);
size_t	spx_aligned_buffer_size(size_t block_size);
size_t	spx_advance_block_index(size_t global_index,
			size_t bytes_read, size_t block_size);
void	spx_print_plan(const t_spx_options *options);
void	spx_reverse_bytes(unsigned char *array, size_t start, size_t end);
size_t	spx_shift_for_block(uint32_t seed, size_t block_index,
			size_t block_size);
void	spx_rotate_block(unsigned char *buffer, size_t offset,
			size_t length, size_t shift);
void	spx_transform_chunk(unsigned char *buffer, size_t bytes_read,
			const t_spx_options *options, size_t global_index);
void	spx_process_full_blocks(t_spx_job *job);
void	spx_process_tail(t_spx_job *job);

#endif
