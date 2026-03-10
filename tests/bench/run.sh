#!/bin/sh

set -u

ROOT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")/../.." && pwd)
BENCH_ROOT="/tmp/spx-bench"
EXPORT_ROOT="$ROOT_DIR/tests/.bench"
BUILD_DIR="$BENCH_ROOT/build"
BIN_DIR="$BENCH_ROOT/bin"
CASE_DIR="$BENCH_ROOT/cases"
RESULT_DIR="$BENCH_ROOT/results"
LOG_DIR="$BENCH_ROOT/logs"
RAW_FILE="$RESULT_DIR/benchmark.tsv"
SUMMARY_FILE="$RESULT_DIR/benchmark-summary.md"
RUN_COUNT=3

prepare_dirs()
{
	rm -rf "$BENCH_ROOT" "$EXPORT_ROOT/results" "$EXPORT_ROOT/logs"
	mkdir -p "$BUILD_DIR" "$BIN_DIR" "$CASE_DIR" "$RESULT_DIR" "$LOG_DIR"
	mkdir -p "$EXPORT_ROOT/results" "$EXPORT_ROOT/logs"
}

show_log_and_exit()
{
	log_file=$1
	printf '\nBenchmark build failed. Log: %s\n' "$log_file"
	cat "$log_file"
	exit 1
}

build_make_single()
{
	log_file="$LOG_DIR/make-single.log"
	(
		cd "$ROOT_DIR" \
		&& make fclean \
		&& make
	) >"$log_file" 2>&1 || show_log_and_exit "$log_file"
	cp "$ROOT_DIR/spx" "$BIN_DIR/spx_make_single"
}

build_make_openmp()
{
	log_file="$LOG_DIR/make-openmp.log"
	(
		cd "$ROOT_DIR" \
		&& make fclean \
		&& make USE_OPENMP=1
	) >"$log_file" 2>&1 || show_log_and_exit "$log_file"
	cp "$ROOT_DIR/spx" "$BIN_DIR/spx_make_openmp"
}

build_cmake_default()
{
	log_file="$LOG_DIR/cmake-default.log"
	(
		cd "$ROOT_DIR" \
		&& cmake -S . -B "$BUILD_DIR/cmake-default" \
		&& cmake --build "$BUILD_DIR/cmake-default"
	) >"$log_file" 2>&1 || show_log_and_exit "$log_file"
	cp "$BUILD_DIR/cmake-default/spx" "$BIN_DIR/spx_cmake_default"
}

make_random_file()
{
	path=$1
	size_mb=$2
	dd if=/dev/urandom of="$path" bs=1M count="$size_mb" status=none
}

make_png_file()
{
	path=$1
	ffmpeg -y -v error -f lavfi -i testsrc=size=1920x1080:rate=1 \
		-frames:v 1 "$path"
}

make_mp4_file()
{
	path=$1
	ffmpeg -y -v error -f lavfi -i testsrc=size=1280x720:rate=24 \
		-t 2 -pix_fmt yuv420p "$path"
}

benchmark_case()
{
	name=$1
	bytes=$2
	output_path=$3
	shift 3
	run=1
	durations_file="$RESULT_DIR/$name.ns"
	: >"$durations_file"
	while [ "$run" -le "$RUN_COUNT" ]
	do
		stdout_file="$RESULT_DIR/$name.run$run.stdout"
		stderr_file="$RESULT_DIR/$name.run$run.stderr"
		rm -f "$output_path"
		start_ns=$(date +%s%N)
		"$@" >"$stdout_file" 2>"$stderr_file"
		status=$?
		end_ns=$(date +%s%N)
		if [ "$status" -ne 0 ]
		then
			printf '\nBenchmark case failed: %s\n' "$name"
			cat "$stderr_file"
			exit 1
		fi
		duration_ns=$((end_ns - start_ns))
		printf '%s\n' "$duration_ns" >>"$durations_file"
		run=$((run + 1))
	done
	median_ns=$(sort -n "$durations_file" | awk 'NR == 2 { print $1 }')
	median_ms=$(awk -v ns="$median_ns" \
		'BEGIN { printf "%.2f", ns / 1000000 }')
	median_mibs=$(awk -v bytes="$bytes" -v ns="$median_ns" \
		'BEGIN { printf "%.2f", (bytes / 1048576) / (ns / 1000000000) }')
	printf '%s\t%s\t%s\t%s\n' "$name" "$bytes" "$median_ms" \
		"$median_mibs" >>"$RAW_FILE"
	printf '%s: %s MiB/s (%s ms)\n' "$name" "$median_mibs" "$median_ms"
}

write_summary_header()
{
	backend_make_single=$("$BIN_DIR/spx_make_single" --info | tr '\n' ';')
	backend_make_openmp=$("$BIN_DIR/spx_make_openmp" --info | tr '\n' ';')
	backend_cmake=$("$BIN_DIR/spx_cmake_default" --info | tr '\n' ';')
	{
		printf '%s\n' '# SPX Benchmark Summary'
		printf '\n'
		printf '%s\n' "- Host: \`$(uname -a)\`"
		printf '%s\n' "- CPU threads: \`$(nproc)\`"
		printf '%s\n' "- GCC: \`$(gcc --version | head -n 1)\`"
		printf '%s\n' "- Make single info: \`$backend_make_single\`"
		printf '%s\n' "- Make OpenMP info: \`$backend_make_openmp\`"
		printf '%s\n' "- CMake default info: \`$backend_cmake\`"
		printf '\n'
		printf '%s\n' '| Scenario | Bytes | Median ms | MiB/s |'
		printf '%s\n' '| --- | ---: | ---: | ---: |'
	} >"$SUMMARY_FILE"
}

append_summary_table()
{
	awk -F '\t' \
		'NR > 1 { printf "| %s | %s | %s | %s |\n", $1, $2, $3, $4 }' \
		"$RAW_FILE" >>"$SUMMARY_FILE"
}

print_banner()
{
	printf 'SPX benchmark runner\n'
	printf 'Root: %s\n' "$ROOT_DIR"
	printf 'Bench root: %s\n' "$BENCH_ROOT"
	printf 'This suite builds default binaries and captures median wall time.\n'
}

export_results()
{
	cp "$RAW_FILE" "$EXPORT_ROOT/results/benchmark.tsv"
	cp "$SUMMARY_FILE" "$EXPORT_ROOT/results/benchmark-summary.md"
	cp "$LOG_DIR"/*.log "$EXPORT_ROOT/logs/"
}

main()
{
	core_128m="$CASE_DIR/core-128m.bin"
	core_out="$CASE_DIR/core-output.bin"
	range_out="$CASE_DIR/range-output.bin"
	image_input="$CASE_DIR/input.png"
	image_output="$CASE_DIR/output.jpg"
	video_input="$CASE_DIR/input.mp4"
	video_output="$CASE_DIR/output.mkv"
	image_bytes=0
	video_bytes=0

	print_banner
	prepare_dirs
	build_make_single
	build_make_openmp
	build_cmake_default
	printf 'scenario\tbytes\tmedian_ms\tmedian_mibs\n' >"$RAW_FILE"
	make_random_file "$core_128m" 128
	make_png_file "$image_input"
	make_mp4_file "$video_input"
	image_bytes=$(wc -c <"$image_input")
	video_bytes=$(wc -c <"$video_input")
	benchmark_case "make-single-core-128m-block4096" 134217728 \
		"$core_out" "$BIN_DIR/spx_make_single" enc "$core_128m" \
		"$core_out" 1071 4096
	benchmark_case "make-openmp-core-128m-block4096" 134217728 \
		"$core_out" "$BIN_DIR/spx_make_openmp" enc "$core_128m" \
		"$core_out" 1071 4096
	benchmark_case "cmake-default-core-128m-block4096" 134217728 \
		"$core_out" "$BIN_DIR/spx_cmake_default" enc "$core_128m" \
		"$core_out" 1071 4096
	benchmark_case "make-openmp-core-128m-block1024" 134217728 \
		"$core_out" "$BIN_DIR/spx_make_openmp" enc "$core_128m" \
		"$core_out" 1071 1024
	benchmark_case "make-openmp-core-128m-block16384" 134217728 \
		"$core_out" "$BIN_DIR/spx_make_openmp" enc "$core_128m" \
		"$core_out" 1071 16384
	benchmark_case "make-openmp-range-128m-half" 134217728 \
		"$range_out" "$BIN_DIR/spx_make_openmp" enc "$core_128m" \
		"$range_out" 1071 4096 --offset 33554432 --length 67108864
	benchmark_case "make-single-image-1080p-cell8" "$image_bytes" \
		"$image_output" "$BIN_DIR/spx_make_single" --image \
		"$image_input" "$image_output" 8
	benchmark_case "make-single-video-720p-cell8" "$video_bytes" \
		"$video_output" "$BIN_DIR/spx_make_single" --video \
		"$video_input" "$video_output" 8
	write_summary_header
	append_summary_table
	export_results
	printf '\nSummary file: %s\n' "$SUMMARY_FILE"
}

main "$@"
