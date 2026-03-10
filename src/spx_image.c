#include "spx_internal.h"
#include "stb_image.h"
#include "stb_image_write.h"
#include <ctype.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static int	spx_image_char_equal(char left, char right)
{
	return (tolower((unsigned char)left) == tolower((unsigned char)right));
}

static int	spx_image_has_extension(const char *path, const char *extension)
{
	size_t	path_length;
	size_t	ext_length;
	size_t	index;

	path_length = strlen(path);
	ext_length = strlen(extension);
	if (path_length < ext_length)
		return (0);
	index = 0;
	path += path_length - ext_length;
	while (extension[index] != '\0')
	{
		if (!spx_image_char_equal(path[index], extension[index]))
			return (0);
		index++;
	}
	return (1);
}

static int	spx_image_load(const t_spx_options *options, int *width, int *height,
		unsigned char **pixels)
{
	int	channels;

	*pixels = stbi_load(options->input_path, width, height, &channels, 4);
	if (*pixels == NULL)
	{
		fprintf(stderr, "Error: unsupported image format.\n");
		return (0);
	}
	return (1);
}

static int	spx_image_write_png(const char *path, int width, int height,
		unsigned char *pixels)
{
	if (!stbi_write_png(path, width, height, 4, pixels, width * 4))
	{
		fprintf(stderr, "Error: could not write image output.\n");
		return (0);
	}
	return (1);
}

static unsigned char	*spx_image_make_rgb(const unsigned char *pixels,
		int width, int height)
{
	size_t			pixel_count;
	size_t			index;
	unsigned char	*rgb;

	pixel_count = (size_t)width * (size_t)height;
	rgb = malloc(pixel_count * 3);
	if (rgb == NULL)
		return (NULL);
	index = 0;
	while (index < pixel_count)
	{
		rgb[index * 3] = pixels[index * 4];
		rgb[index * 3 + 1] = pixels[index * 4 + 1];
		rgb[index * 3 + 2] = pixels[index * 4 + 2];
		index++;
	}
	return (rgb);
}

static int	spx_image_write_jpeg(const char *path, int width, int height,
		const unsigned char *pixels)
{
	unsigned char	*rgb_pixels;
	int				status;

	rgb_pixels = spx_image_make_rgb(pixels, width, height);
	if (rgb_pixels == NULL)
		return (fprintf(stderr, "Error: out of memory.\n"), 0);
	status = stbi_write_jpg(path, width, height, 3, rgb_pixels, 90);
	free(rgb_pixels);
	if (!status)
	{
		fprintf(stderr, "Error: could not write image output.\n");
		return (0);
	}
	return (1);
}

static int	spx_image_write_rgba(const char *path, int width, int height,
		unsigned char *pixels, int format)
{
	int	status;

	status = 0;
	if (format == 1)
		status = stbi_write_bmp(path, width, height, 4, pixels);
	if (format == 2)
		status = stbi_write_tga(path, width, height, 4, pixels);
	if (!status)
	{
		fprintf(stderr, "Error: could not write image output.\n");
		return (0);
	}
	return (1);
}

static int	spx_image_write(const char *path, int width, int height,
		unsigned char *pixels)
{
	if (spx_image_has_extension(path, ".png"))
		return (spx_image_write_png(path, width, height, pixels));
	if (spx_image_has_extension(path, ".bmp"))
		return (spx_image_write_rgba(path, width, height, pixels, 1));
	if (spx_image_has_extension(path, ".tga"))
		return (spx_image_write_rgba(path, width, height, pixels, 2));
	if (spx_image_has_extension(path, ".jpg")
		|| spx_image_has_extension(path, ".jpeg"))
		return (spx_image_write_jpeg(path, width, height, pixels));
	fprintf(stderr, "Error: unsupported image output format.\n");
	return (0);
}

static int	spx_image_index(int width, int x, int y)
{
	return ((y * width + x) * 4);
}

static int	spx_image_min(int left, int right)
{
	if (left < right)
		return (left);
	return (right);
}

static void	spx_image_apply_block(unsigned char *pixels, int width, int height,
		int start_x, int start_y, int cell)
{
	int				end_x;
	int				end_y;
	int				x;
	int				y;
	int				count;
	unsigned int	sum[4];
	int				index;

	end_x = spx_image_min(start_x + cell, width);
	end_y = spx_image_min(start_y + cell, height);
	sum[0] = 0;
	sum[1] = 0;
	sum[2] = 0;
	sum[3] = 0;
	count = 0;
	y = start_y;
	while (y < end_y)
	{
		x = start_x;
		while (x < end_x)
		{
			index = spx_image_index(width, x, y);
			sum[0] += pixels[index];
			sum[1] += pixels[index + 1];
			sum[2] += pixels[index + 2];
			sum[3] += pixels[index + 3];
			count++;
			x++;
		}
		y++;
	}
	y = start_y;
	while (y < end_y)
	{
		x = start_x;
		while (x < end_x)
		{
			index = spx_image_index(width, x, y);
			pixels[index] = (unsigned char)(sum[0] / count);
			pixels[index + 1] = (unsigned char)(sum[1] / count);
			pixels[index + 2] = (unsigned char)(sum[2] / count);
			pixels[index + 3] = (unsigned char)(sum[3] / count);
			x++;
		}
		y++;
	}
}

static void	spx_image_apply(unsigned char *pixels, int width, int height,
		size_t cell_size)
{
	int	x;
	int	y;
	int	cell;

	cell = (int)cell_size;
	y = 0;
	while (y < height)
	{
		x = 0;
		while (x < width)
		{
			spx_image_apply_block(pixels, width, height, x, y, cell);
			x += cell;
		}
		y += cell;
	}
}

int	spx_process_image(const t_spx_options *options)
{
	int				width;
	int				height;
	unsigned char	*pixels;

	if (!spx_validate_io_paths(options))
		return (1);
	if (!spx_image_load(options, &width, &height, &pixels))
		return (1);
	spx_image_apply(pixels, width, height, options->image_cell_size);
	if (!spx_image_write(options->output_path, width, height, pixels))
	{
		stbi_image_free(pixels);
		return (1);
	}
	stbi_image_free(pixels);
	return (0);
}
