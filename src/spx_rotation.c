#include "spx_internal.h"

void	spx_reverse_bytes(unsigned char *array, size_t start, size_t end)
{
	unsigned char	tmp;

	while (start < end)
	{
		tmp = array[start];
		array[start] = array[end];
		array[end] = tmp;
		start++;
		end--;
	}
}

size_t	spx_shift_for_block(uint32_t seed, size_t block_index,
		size_t block_size)
{
	uint32_t	hash;

	if (block_size <= 1)
		return (0);
	hash = seed ^ (uint32_t)(block_index * 2654435761u);
	hash ^= hash >> 16;
	hash *= 0x85ebca6b;
	hash ^= hash >> 13;
	hash *= 0xc2b2ae35;
	hash ^= hash >> 16;
	return ((hash % (block_size - 1)) + 1);
}

void	spx_rotate_block(unsigned char *buffer, size_t offset,
		size_t length, size_t shift)
{
	if (length <= 1)
		return ;
	shift %= length;
	if (shift == 0)
		return ;
	spx_reverse_bytes(buffer, offset, offset + shift - 1);
	spx_reverse_bytes(buffer, offset + shift, offset + length - 1);
	spx_reverse_bytes(buffer, offset, offset + length - 1);
}
