#include "spx_internal.h"
#include <ctype.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

typedef struct s_spx_video_profile
{
	const char	*extension;
	const char	*output_args;
}	t_spx_video_profile;

static int	spx_video_char_equal(char left, char right)
{
	return (tolower((unsigned char)left) == tolower((unsigned char)right));
}

static int	spx_video_has_extension(const char *path, const char *extension)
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
		if (!spx_video_char_equal(path[index], extension[index]))
			return (0);
		index++;
	}
	return (1);
}

static const t_spx_video_profile	*spx_video_profile_for_output(
		const char *path)
{
	static const t_spx_video_profile	profiles[] = {
		{".mp4", "-c:v libx264 -pix_fmt yuv420p -movflags +faststart -f mp4"},
		{".mkv", "-c:v libx264 -pix_fmt yuv420p -f matroska"},
		{".mov", "-c:v libx264 -pix_fmt yuv420p -f mov"},
		{NULL, NULL}
	};
	size_t								index;

	index = 0;
	while (profiles[index].extension != NULL)
	{
		if (spx_video_has_extension(path, profiles[index].extension))
			return (&profiles[index]);
		index++;
	}
	return (NULL);
}

static size_t	spx_video_quote_size(const char *path)
{
#ifndef _WIN32
	size_t	index;
	size_t	size;
#endif

#ifdef _WIN32
	return (strlen(path) + 3);
#else
	index = 0;
	size = 3;
	while (path[index] != '\0')
	{
		if (path[index] == '\'')
			size += 4;
		else
			size++;
		index++;
	}
	return (size);
#endif
}

static void	spx_video_quote_copy(char *quoted, const char *path)
{
	size_t	in_index;
	size_t	out_index;

	in_index = 0;
	out_index = 0;
#ifdef _WIN32
	quoted[out_index++] = '"';
	while (path[in_index] != '\0')
		quoted[out_index++] = path[in_index++];
	quoted[out_index++] = '"';
#else
	quoted[out_index++] = '\'';
	while (path[in_index] != '\0')
	{
		if (path[in_index] == '\'')
		{
			quoted[out_index++] = '\'';
			quoted[out_index++] = '\\';
			quoted[out_index++] = '\'';
			quoted[out_index++] = '\'';
		}
		else
			quoted[out_index++] = path[in_index];
		in_index++;
	}
	quoted[out_index++] = '\'';
#endif
	quoted[out_index] = '\0';
}

static char	*spx_video_quote_path(const char *path)
{
	char	*quoted;

	quoted = malloc(spx_video_quote_size(path));
	if (quoted == NULL)
		return (NULL);
	spx_video_quote_copy(quoted, path);
	return (quoted);
}

static char	*spx_video_build_command(const t_spx_options *options)
{
	const t_spx_video_profile	*profile;
	char						*input_path;
	char						*output_path;
	char						*command;
	size_t						command_size;
	unsigned long				cell_size;

	profile = spx_video_profile_for_output(options->output_path);
	if (profile == NULL)
		return (NULL);
	input_path = spx_video_quote_path(options->input_path);
	output_path = spx_video_quote_path(options->output_path);
	if (input_path == NULL || output_path == NULL)
		return (free(input_path), free(output_path), NULL);
	command_size = strlen(input_path) + strlen(output_path)
		+ strlen(profile->output_args) + 512;
	command = malloc(command_size);
	if (command == NULL)
		return (free(input_path), free(output_path), NULL);
	cell_size = (unsigned long)options->video_cell_size;
	snprintf(command, command_size, "ffmpeg -y -v error -nostdin -i %s "
		"-vf \"scale='max(1,trunc(iw/%lu))':'max(1,trunc(ih/%lu))':"
		"flags=neighbor,scale=iw:ih:flags=neighbor\" -map 0:v:0 -an "
		"-threads 1 -map_metadata -1 -fflags +bitexact "
		"-flags:v +bitexact %s %s", input_path, cell_size, cell_size,
		profile->output_args, output_path);
	free(input_path);
	free(output_path);
	return (command);
}

static int	spx_video_run_ffmpeg(const t_spx_options *options)
{
	char	*command;
	int		status;

	command = spx_video_build_command(options);
	if (command == NULL)
	{
		fprintf(stderr, "Error: out of memory.\n");
		return (0);
	}
	status = system(command);
	free(command);
	if (status != 0)
	{
		remove(options->output_path);
		fprintf(stderr, "Error: ffmpeg not found or video processing failed.\n");
		return (0);
	}
	return (1);
}

int	spx_process_video(const t_spx_options *options)
{
	if (spx_video_profile_for_output(options->output_path) == NULL)
	{
		fprintf(stderr, "Error: unsupported video output format.\n");
		return (1);
	}
	if (!spx_validate_io_paths(options))
		return (1);
	if (!spx_video_run_ffmpeg(options))
		return (1);
	return (0);
}
