#include "spx_internal.h"
#include <string.h>
#include <sys/stat.h>

#ifdef _WIN32
# include <ctype.h>
typedef struct __stat64	t_spx_stat;
# define spx_stat_file _stat64
#else
typedef struct stat	t_spx_stat;
# define spx_stat_file stat
#endif

static int	spx_same_text_path(const char *left, const char *right)
{
#ifdef _WIN32
	while (*left != '\0' && *right != '\0')
	{
		if (tolower((unsigned char)*left) != tolower((unsigned char)*right))
			return (0);
		left++;
		right++;
	}
	return (*left == *right);
#else
	return (strcmp(left, right) == 0);
#endif
}

static int	spx_stat_path(const char *path, t_spx_stat *info)
{
	return (spx_stat_file(path, info) == 0);
}

static int	spx_same_existing_file(const char *input_path,
		const char *output_path)
{
	t_spx_stat	input_info;
	t_spx_stat	output_info;

	if (!spx_stat_path(input_path, &input_info))
		return (0);
	if (!spx_stat_path(output_path, &output_info))
		return (0);
	if (input_info.st_dev != output_info.st_dev)
		return (0);
	if (input_info.st_ino != output_info.st_ino)
		return (0);
	return (1);
}

int	spx_validate_io_paths(const t_spx_options *options)
{
	if (spx_same_text_path(options->input_path, options->output_path)
		|| spx_same_existing_file(options->input_path, options->output_path))
	{
		fprintf(stderr, "Error: input and output must be different files.\n");
		return (0);
	}
	return (1);
}
