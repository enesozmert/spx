cmake_minimum_required(VERSION 3.20)

project(spx VERSION 0.1.0 LANGUAGES C)

set(CMAKE_C_STANDARD 11)
set(CMAKE_C_STANDARD_REQUIRED ON)
set(CMAKE_C_EXTENSIONS OFF)

if (NOT CMAKE_CONFIGURATION_TYPES AND NOT CMAKE_BUILD_TYPE)
	set(CMAKE_BUILD_TYPE Release CACHE STRING "Build type" FORCE)
endif()

option(SPX_ENABLE_OPENMP "Enable OpenMP backend when available" ON)

set(SPX_SOURCES
	src/main.c
	src/spx_args.c
	src/spx_backend.c
	src/spx_cli.c
	src/spx_chunk.c
	src/spx_image.c
	src/spx_image_stb.c
	src/spx_parse_utils.c
	src/spx_paths.c
	src/spx_preview.c
	src/spx_process.c
	src/spx_rotation.c
	src/spx_runtime.c
	src/spx_video.c
	src/spx_workers.c
)

add_executable(spx ${SPX_SOURCES})
target_include_directories(spx PRIVATE include src third_party/stb)

if (MSVC)
	target_compile_options(spx PRIVATE /W4 /WX)
else()
	target_compile_options(spx PRIVATE -Wall -Wextra -Werror)
	target_link_libraries(spx PRIVATE m)
endif()

if (SPX_ENABLE_OPENMP)
	find_package(OpenMP)
	if (OpenMP_C_FOUND)
		target_compile_definitions(spx PRIVATE SPX_HAS_OPENMP=1)
		target_link_libraries(spx PRIVATE OpenMP::OpenMP_C)
	endif()
endif()
