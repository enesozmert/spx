#ifndef SPX_H
# define SPX_H

# include <stddef.h>
# include <stdint.h>

# define SPX_VERSION_STRING "0.1.0"
# define SPX_COMMAND_PROCESS 1
# define SPX_COMMAND_HELP 2
# define SPX_COMMAND_VERSION 3
# define SPX_COMMAND_INFO 4
# define SPX_COMMAND_IMAGE 5
# define SPX_COMMAND_VIDEO 6
# define SPX_DEFAULT_BLOCK_SIZE 4096UL
# define SPX_TARGET_BUFFER_SIZE (64UL * 1024UL * 1024UL)

typedef struct s_spx_options
{
	const char	*program_name;
	const char	*input_path;
	const char	*output_path;
	const char	*manifest_path;
	uint32_t	seed;
	size_t		block_size;
	size_t		image_cell_size;
	size_t		video_cell_size;
	size_t		range_offset;
	size_t		range_length;
	int			has_range;
	int			command;
	int			dry_run;
	int			reverse;
}	t_spx_options;

int			spx_parse_args(int argc, char **argv, t_spx_options *options);
int			spx_execute(const t_spx_options *options);
int			spx_process_file(const t_spx_options *options);
int			spx_run(int argc, char **argv);
void		spx_print_info(void);
void		spx_print_usage(const char *program_name);
void		spx_print_version(void);
const char	*spx_build_backend(void);
int			spx_thread_count(void);

#endif
