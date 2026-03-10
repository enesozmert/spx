#include "spx_internal.h"
#include <errno.h>
#include <limits.h>
#include <stdlib.h>
#include <string.h>

static int	spx_is_decimal(const char *text)
{
	size_t	index;

	if (text[0] == '\0')
		return (0);
	index = 0;
	while (text[index] != '\0')
	{
		if (text[index] < '0' || text[index] > '9')
			return (0);
		index++;
	}
	return (1);
}

static int	spx_parse_u64(const char *text, unsigned long long *value)
{
	char				*end_ptr;
	unsigned long long	result;

	if (!spx_is_decimal(text))
		return (0);
	errno = 0;
	end_ptr = NULL;
	result = strtoull(text, &end_ptr, 10);
	if (errno != 0 || end_ptr == NULL || *end_ptr != '\0')
		return (0);
	*value = result;
	return (1);
}

int	spx_match_mode(const char *arg, int *reverse)
{
	if (strcmp(arg, "enc") == 0 || strcmp(arg, "encrypt") == 0)
	{
		*reverse = 0;
		return (1);
	}
	if (strcmp(arg, "dec") == 0 || strcmp(arg, "decrypt") == 0)
	{
		*reverse = 1;
		return (1);
	}
	return (0);
}

int	spx_parse_seed(const char *arg, uint32_t *seed)
{
	unsigned long long	value;

	if (!spx_parse_u64(arg, &value) || value > UINT32_MAX)
		return (0);
	*seed = (uint32_t)value;
	return (1);
}

int	spx_parse_block_size(const char *arg, size_t *block_size)
{
	if (!spx_parse_size_value(arg, block_size))
		return (0);
	if (*block_size < 2)
		return (0);
	return (1);
}

int	spx_parse_size_value(const char *arg, size_t *value)
{
	unsigned long long	parsed;

	if (!spx_parse_u64(arg, &parsed))
		return (0);
	if (parsed > SIZE_MAX)
		return (0);
	*value = (size_t)parsed;
	return (1);
}

int	spx_is_help_arg(const char *arg)
{
	if (strcmp(arg, "help") == 0)
		return (1);
	if (strcmp(arg, "-h") == 0)
		return (1);
	if (strcmp(arg, "--help") == 0)
		return (1);
	return (0);
}

int	spx_is_version_arg(const char *arg)
{
	if (strcmp(arg, "version") == 0)
		return (1);
	if (strcmp(arg, "--version") == 0)
		return (1);
	return (0);
}

int	spx_is_info_arg(const char *arg)
{
	if (strcmp(arg, "info") == 0)
		return (1);
	if (strcmp(arg, "--info") == 0)
		return (1);
	return (0);
}
