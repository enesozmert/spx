#!/bin/sh

set -u

ROOT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")/../.." && pwd)
TEST_TMP="$ROOT_DIR/tests/.tmp"
TEST_BUILD="$ROOT_DIR/tests/.build"
BIN_DIR="$TEST_TMP/bin"
LOG_DIR="$TEST_TMP/logs"
CASE_ROOT="$TEST_TMP/cases"

. "$ROOT_DIR/tests/lib/assert.sh"

prepare_dirs()
{
	rm -rf "$TEST_TMP" "$TEST_BUILD"
	mkdir -p "$BIN_DIR" "$LOG_DIR" "$CASE_ROOT"
}

show_log_and_exit()
{
	log_file=$1
	printf '\nBuild failed. Log: %s\n' "$log_file"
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

build_cmake_single()
{
	log_file="$LOG_DIR/cmake-single.log"
	(
		cd "$ROOT_DIR" \
		&& cmake -S . -B "$TEST_BUILD/cmake-single" -DSPX_ENABLE_OPENMP=OFF \
		&& cmake --build "$TEST_BUILD/cmake-single"
	) >"$log_file" 2>&1 || show_log_and_exit "$log_file"
	cp "$TEST_BUILD/cmake-single/spx" "$BIN_DIR/spx_cmake_single"
}

create_case_dir()
{
	name=$1
	dir="$CASE_ROOT/$name"
	rm -rf "$dir"
	mkdir -p "$dir"
	printf '%s\n' "$dir"
}

make_random_file()
{
	path=$1
	size=$2
	dd if=/dev/urandom of="$path" bs=1 count="$size" 2>/dev/null
}

make_large_random_file()
{
	path=$1
	dd if=/dev/urandom of="$path" bs=1M count=65 2>/dev/null
}

make_text_file()
{
	path=$1
	cat >"$path" <<'EOF'
42 school style projects need clean build files, predictable CLI behavior,
clear docs and repeatable test workflows.
EOF
}

make_bmp_file()
{
	path=$1
	printf '%s' \
		'Qk1mAAAAAAAAADYAAAAoAAAABAAAAAQAAAABABgAAAAAADAAAAATCwAAEwsAAAAA' \
		'AAAAAAAAAAD/AP8A/wAAAP///wD/AP//QEBA////AID//wCA/4AAAAAAMmSWlmQy' \
		'FMhQUBTI' | base64 -d >"$path"
}

make_png_file()
{
	path=$1
	printf '%s' \
		'iVBORw0KGgoAAAANSUhEUgAAAAQAAAAECAYAAACp8Z5+AAAAAXNSR0IArs4c6QAA' \
		'AARnQU1BAACxjwv8YQUAAAAJcEhZcwAADsMAAA7DAcdvqGQAAAAxSURBVBhXJYrB' \
		'CQAgDMQyT6e8ZbqHf4eKVrlAIByChJHK2yC/iI0hdpVJxLX/kcgNB/R2JYyey6oG' \
		'AAAAAElFTkSuQmCC' | base64 -d >"$path"
}

make_jpeg_file()
{
	path=$1
	printf '%s' \
		'/9j/4AAQSkZJRgABAQEAYABgAAD/2wBDAAMCAgMCAgMDAwMEAwMEBQgFBQQEBQoH' \
		'BwYIDAoMDAsKCwsNDhIQDQ4RDgsLEBYQERMUFRUVDA8XGBYUGBIUFRT/2wBDAQME' \
		'BAUEBQkFBQkUDQsNFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQUFBQU' \
		'FBQUFBQUFBQUFBQUFBT/wAARCAAEAAQDASIAAhEBAxEB/8QAHwAAAQUBAQEBAQEA' \
		'AAAAAAAAAAECAwQFBgcICQoL/8QAtRAAAgEDAwIEAwUFBAQAAAF9AQIDAAQRBRIh' \
		'MUEGE1FhByJxFDKBkaEII0KxwRVS0fAkM2JyggkKFhcYGRolJicoKSo0NTY3ODk6Q0' \
		'RFRkdISUpTVFVWV1hZWmNkZWZnaGlqc3R1dnd4eXqDhIWGh4iJipKTlJWWl5iZmqKj' \
		'pKWmp6ipqrKztLW2t7i5usLDxMXGx8jJytLT1NXW19jZ2uHi4+Tl5ufo6erx8vP09f' \
		'b3+Pn6/8QAHwEAAwEBAQEBAQEBAQAAAAAAAAECAwQFBgcICQoL/8QAtREAAgECBA' \
		'QDBAcFBAQAAQJ3AAECAxEEBSExBhJBUQdhcRMiMoEIFEKRobHBCSMzUvAVYnLRCh' \
		'YkNOEl8RcYGRomJygpKjU2Nzg5OkNERUZHSElKU1RVVldYWVpjZGVmZ2hpanN0dXZ3' \
		'eHl6goOEhYaHiImKkpOUlZaXmJmaoqOkpaanqKmqsrO0tba3uLm6wsPExcbHyMnK0t' \
		'PU1dbX2Nna4uPk5ebn6Onq8vP09fb3+Pn6/9oADAMBAAIRAxEAPwCrZ/GXxR8A/Hf' \
		'xE8I+Dri0stGg18yLHNYQSsSbO1UcsnGFVF4xnbubLMzMUUVNDLcDiqFKviKEJzlG' \
		'LbcU23yrdtXZ8ZmmLxNPGVIwqSSvsm+x/9k=' | base64 -d >"$path"
}

make_mp4_file()
{
	path=$1
	ffmpeg -y -v error -f lavfi -i testsrc=size=16x16:rate=10 \
		-t 1 -pix_fmt yuv420p "$path"
}

make_mkv_file()
{
	path=$1
	ffmpeg -y -v error -f lavfi -i testsrc=size=16x16:rate=10 \
		-t 1 -c:v libx264 -pix_fmt yuv420p "$path"
}

make_png_signature_file()
{
	path=$1
	printf '\211PNG\r\n\032\n' >"$path"
}

make_bmp_signature_file()
{
	path=$1
	printf 'BM' >"$path"
}

make_jpeg_signature_file()
{
	path=$1
	printf '\377\330' >"$path"
}

print_banner()
{
	printf 'SPX test runner\n'
	printf 'Root: %s\n' "$ROOT_DIR"
	printf 'Binaries will be built with Makefile and CMake on Arch Linux.\n'
}

test_cli_usage()
{
	case_dir=$(create_case_dir "cli-usage")
	stdout_file="$case_dir/stdout.log"
	stderr_file="$case_dir/stderr.log"

	test_begin "cli_usage_without_args"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single"
	status=$?
	assert_failure "$status" "no-arg invocation should fail"
	assert_contains "$stderr_file" "Usage:" "usage text should be printed"
	test_end
}

test_cli_help_modes()
{
	case_dir=$(create_case_dir "cli-help")
	stdout_file="$case_dir/stdout.log"
	stderr_file="$case_dir/stderr.log"

	test_begin "cli_help_modes"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" --help
	status=$?
	assert_success "$status" "--help should succeed"
	assert_contains "$stdout_file" "Usage:" "--help should print usage"
	assert_file_empty "$stderr_file" "--help should not print stderr"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" help
	status=$?
	assert_success "$status" "help alias should succeed"
	assert_contains "$stdout_file" "Usage:" "help alias should print usage"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" -h
	status=$?
	assert_success "$status" "-h should succeed"
	assert_contains "$stdout_file" "Usage:" "-h should print usage"
	test_end
}

test_cli_version_modes()
{
	case_dir=$(create_case_dir "cli-version")
	stdout_file="$case_dir/stdout.log"
	stderr_file="$case_dir/stderr.log"

	test_begin "cli_version_modes"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" --version
	status=$?
	assert_success "$status" "--version should succeed"
	assert_contains "$stdout_file" "spx 0.1.0" \
		"--version should print version"
	assert_file_empty "$stderr_file" "--version should not print stderr"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" version
	status=$?
	assert_success "$status" "version alias should succeed"
	assert_contains "$stdout_file" "spx 0.1.0" \
		"version alias should print version"
	test_end
}

test_cli_info_modes()
{
	case_dir=$(create_case_dir "cli-info")
	stdout_file="$case_dir/stdout.log"
	stderr_file="$case_dir/stderr.log"

	test_begin "cli_info_modes"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" --info
	status=$?
	assert_success "$status" "--info should succeed"
	assert_contains "$stdout_file" "spx 0.1.0" \
		"--info should print version"
	assert_contains "$stdout_file" "backend: single-thread" \
		"--info should print backend"
	assert_contains "$stdout_file" "threads: 1" \
		"--info should print thread count"
	assert_contains "$stdout_file" "default_block_size: 4096" \
		"--info should print default block size"
	assert_contains "$stdout_file" "target_buffer_size: 67108864" \
		"--info should print target buffer size"
	assert_file_empty "$stderr_file" "--info should not print stderr"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" info
	status=$?
	assert_success "$status" "info alias should succeed"
	assert_contains "$stdout_file" "backend: single-thread" \
		"info alias should print backend"
	test_end
}

test_invalid_mode()
{
	case_dir=$(create_case_dir "invalid-mode")
	input_file="$case_dir/input.bin"
	output_file="$case_dir/output.bin"
	stdout_file="$case_dir/stdout.log"
	stderr_file="$case_dir/stderr.log"

	make_random_file "$input_file" 32
	test_begin "invalid_mode_rejected"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" nope "$input_file" "$output_file" 7
	status=$?
	assert_failure "$status" "invalid mode should fail"
	assert_contains "$stderr_file" "Error: invalid mode or seed value." \
		"invalid mode error should be reported"
	test_end
}

test_invalid_seed_and_block()
{
	case_dir=$(create_case_dir "invalid-seed-block")
	input_file="$case_dir/input.bin"
	output_file="$case_dir/output.bin"
	stdout_file="$case_dir/stdout.log"
	stderr_file="$case_dir/stderr.log"

	make_random_file "$input_file" 32
	test_begin "invalid_seed_and_block_values"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" enc "$input_file" "$output_file" abc
	status=$?
	assert_failure "$status" "alphabetic seed should fail"
	assert_contains "$stderr_file" "Error: invalid mode or seed value." \
		"seed parse error should be reported"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" enc "$input_file" "$output_file" \
		4294967296
	status=$?
	assert_failure "$status" "overflow seed should fail"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" enc "$input_file" "$output_file" 7 1
	status=$?
	assert_failure "$status" "block size 1 should fail"
	assert_contains "$stderr_file" \
		"Error: block size must be a decimal value >= 2." \
		"block size error should be reported"
	test_end
}

test_invalid_range_options()
{
	case_dir=$(create_case_dir "invalid-range")
	input_file="$case_dir/input.bin"
	output_file="$case_dir/output.bin"
	stdout_file="$case_dir/stdout.log"
	stderr_file="$case_dir/stderr.log"

	make_random_file "$input_file" 64
	test_begin "invalid_range_options"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" enc "$input_file" "$output_file" \
		7 --offset 4
	status=$?
	assert_failure "$status" "missing range length should fail"
	assert_contains "$stderr_file" \
		"Error: --offset and --length must be used together." \
		"missing range length should print clear error"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" enc "$input_file" "$output_file" \
		7 --length 4
	status=$?
	assert_failure "$status" "missing range offset should fail"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" enc "$input_file" "$output_file" \
		7 --offset nope --length 4
	status=$?
	assert_failure "$status" "non-decimal offset should fail"
	assert_contains "$stderr_file" \
		"Error: range values must be decimal numbers." \
		"non-decimal range values should print clear error"
	test_end
}

test_invalid_preview_options()
{
	case_dir=$(create_case_dir "invalid-preview")
	input_file="$case_dir/input.bin"
	output_file="$case_dir/output.bin"
	stdout_file="$case_dir/stdout.log"
	stderr_file="$case_dir/stderr.log"

	make_random_file "$input_file" 64
	test_begin "invalid_preview_options"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" enc "$input_file" "$output_file" \
		7 --manifest
	status=$?
	assert_failure "$status" "missing manifest path should fail"
	assert_contains "$stderr_file" \
		"Error: --manifest requires a path." \
		"missing manifest path should print clear error"
	test_end
}

test_missing_input_file()
{
	case_dir=$(create_case_dir "missing-input")
	output_file="$case_dir/output.bin"
	stdout_file="$case_dir/stdout.log"
	stderr_file="$case_dir/stderr.log"

	test_begin "missing_input_file"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" enc "$case_dir/ghost.bin" "$output_file" 7
	status=$?
	assert_failure "$status" "missing input should fail"
	assert_contains "$stderr_file" "No such file" \
		"system error should mention missing file"
	test_end
}

test_same_input_output_rejected()
{
	case_dir=$(create_case_dir "same-input-output")
	input_file="$case_dir/input.bin"
	copy_file="$case_dir/original.bin"
	stdout_file="$case_dir/stdout.log"
	stderr_file="$case_dir/stderr.log"

	make_random_file "$input_file" 321
	cp "$input_file" "$copy_file"
	test_begin "same_input_output_path_rejected"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" enc "$input_file" "$input_file" 99 16
	status=$?
	assert_failure "$status" "same input/output path should fail"
	assert_contains "$stderr_file" \
		"Error: input and output must be different files." \
		"same-path error should be reported"
	assert_files_equal "$input_file" "$copy_file" \
		"same-path guard should preserve original file"
	test_end
}

test_empty_file_roundtrip()
{
	case_dir=$(create_case_dir "empty-roundtrip")
	input_file="$case_dir/input.bin"
	enc_file="$case_dir/encrypted.bin"
	dec_file="$case_dir/decrypted.bin"
	stdout_file="$case_dir/stdout.log"
	stderr_file="$case_dir/stderr.log"

	: >"$input_file"
	test_begin "empty_file_roundtrip"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" enc "$input_file" "$enc_file" 1071
	status=$?
	assert_success "$status" "empty file encryption should succeed"
	assert_file_exists "$enc_file" "encrypted empty file should exist"
	assert_file_empty "$enc_file" "encrypted empty file should stay empty"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" dec "$enc_file" "$dec_file" 1071
	status=$?
	assert_success "$status" "empty file decryption should succeed"
	assert_files_equal "$input_file" "$dec_file" \
		"empty file should survive roundtrip"
	test_end
}

test_small_tail_roundtrips()
{
	case_dir=$(create_case_dir "small-tail")
	one_byte="$case_dir/one-byte.bin"
	two_byte="$case_dir/two-byte.bin"
	text_file="$case_dir/text.txt"
	enc_one="$case_dir/one-byte.enc"
	dec_one="$case_dir/one-byte.dec"
	enc_two="$case_dir/two-byte.enc"
	dec_two="$case_dir/two-byte.dec"
	enc_text="$case_dir/text.enc"
	dec_text="$case_dir/text.dec"
	stdout_file="$case_dir/stdout.log"
	stderr_file="$case_dir/stderr.log"

	printf 'Z' >"$one_byte"
	printf 'AB' >"$two_byte"
	make_text_file "$text_file"
	test_begin "small_tail_roundtrips"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" enc "$one_byte" "$enc_one" 1
	status=$?
	assert_success "$status" "one-byte encrypt should succeed"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" dec "$enc_one" "$dec_one" 1
	status=$?
	assert_success "$status" "one-byte decrypt should succeed"
	assert_files_equal "$one_byte" "$dec_one" \
		"one-byte file should roundtrip"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" enc "$two_byte" "$enc_two" 9 2
	status=$?
	assert_success "$status" "two-byte encrypt should succeed"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" dec "$enc_two" "$dec_two" 9 2
	status=$?
	assert_success "$status" "two-byte decrypt should succeed"
	assert_files_equal "$two_byte" "$dec_two" \
		"two-byte file should roundtrip"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" enc "$text_file" "$enc_text" 1071
	status=$?
	assert_success "$status" "tail-only text encrypt should succeed"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" dec "$enc_text" "$dec_text" 1071
	status=$?
	assert_success "$status" "tail-only text decrypt should succeed"
	assert_files_equal "$text_file" "$dec_text" \
		"text file should roundtrip with default block"
	test_end
}

test_range_roundtrip_and_boundaries()
{
	case_dir=$(create_case_dir "range-roundtrip")
	input_file="$case_dir/input.bin"
	enc_file="$case_dir/encrypted.bin"
	dec_file="$case_dir/decrypted.bin"
	input_prefix="$case_dir/input-prefix.bin"
	enc_prefix="$case_dir/enc-prefix.bin"
	input_range="$case_dir/input-range.bin"
	enc_range="$case_dir/enc-range.bin"
	input_suffix="$case_dir/input-suffix.bin"
	enc_suffix="$case_dir/enc-suffix.bin"
	stdout_file="$case_dir/stdout.log"
	stderr_file="$case_dir/stderr.log"

	printf '0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ' >"$input_file"
	test_begin "range_roundtrip_and_boundaries"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" enc "$input_file" "$enc_file" \
		1234 4 --offset 5 --length 16
	status=$?
	assert_success "$status" "range encrypt should succeed"
	dd if="$input_file" of="$input_prefix" bs=1 count=5 2>/dev/null
	dd if="$enc_file" of="$enc_prefix" bs=1 count=5 2>/dev/null
	dd if="$input_file" of="$input_range" bs=1 skip=5 count=16 2>/dev/null
	dd if="$enc_file" of="$enc_range" bs=1 skip=5 count=16 2>/dev/null
	dd if="$input_file" of="$input_suffix" bs=1 skip=21 2>/dev/null
	dd if="$enc_file" of="$enc_suffix" bs=1 skip=21 2>/dev/null
	assert_files_equal "$input_prefix" "$enc_prefix" \
		"prefix outside range should stay unchanged"
	assert_files_different "$input_range" "$enc_range" \
		"selected range should change after encrypt"
	assert_files_equal "$input_suffix" "$enc_suffix" \
		"suffix outside range should stay unchanged"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" dec "$enc_file" "$dec_file" \
		1234 4 --offset 5 --length 16
	status=$?
	assert_success "$status" "range decrypt should succeed"
	assert_files_equal "$input_file" "$dec_file" \
		"range mode should roundtrip original file"
	test_end
}

test_range_full_equivalence()
{
	case_dir=$(create_case_dir "range-full-equivalence")
	input_file="$case_dir/input.bin"
	full_file="$case_dir/full.enc"
	range_file="$case_dir/range.enc"
	stdout_file="$case_dir/stdout.log"
	stderr_file="$case_dir/stderr.log"
	input_size=6000

	make_random_file "$input_file" "$input_size"
	test_begin "range_full_equivalence"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" enc "$input_file" "$full_file" 88 32
	status=$?
	assert_success "$status" "full-file encrypt should succeed"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" enc "$input_file" "$range_file" \
		88 32 --offset 0 --length "$input_size"
	status=$?
	assert_success "$status" "full-range encrypt should succeed"
	assert_files_equal "$full_file" "$range_file" \
		"full-range mode should match full-file mode"
	test_end
}

test_range_zero_length_noop()
{
	case_dir=$(create_case_dir "range-zero-length")
	input_file="$case_dir/input.bin"
	output_file="$case_dir/output.bin"
	stdout_file="$case_dir/stdout.log"
	stderr_file="$case_dir/stderr.log"

	make_random_file "$input_file" 513
	test_begin "range_zero_length_noop"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" enc "$input_file" "$output_file" \
		501 8 --offset 20 --length 0
	status=$?
	assert_success "$status" "zero-length range should succeed"
	assert_files_equal "$input_file" "$output_file" \
		"zero-length range should leave file unchanged"
	test_end
}

test_dry_run_mode()
{
	case_dir=$(create_case_dir "dry-run")
	input_file="$case_dir/input.bin"
	output_file="$case_dir/output.bin"
	stdout_file="$case_dir/stdout.log"
	stderr_file="$case_dir/stderr.log"

	make_random_file "$input_file" 128
	test_begin "dry_run_mode"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" enc "$input_file" "$output_file" \
		77 8 --offset 12 --length 20 --dry-run
	status=$?
	assert_success "$status" "dry-run should succeed"
	assert_contains "$stdout_file" "dry_run: yes" \
		"dry-run output should declare preview mode"
	assert_contains "$stdout_file" "range_offset: 12" \
		"dry-run output should show offset"
	assert_contains "$stdout_file" "range_length: 20" \
		"dry-run output should show length"
	assert_file_empty "$stderr_file" "dry-run should not print stderr"
	assert_file_missing "$output_file" "dry-run should not create output file"
	test_end
}

test_manifest_output()
{
	case_dir=$(create_case_dir "manifest-output")
	input_file="$case_dir/input.bin"
	output_file="$case_dir/output.bin"
	manifest_file="$case_dir/manifest.txt"
	stdout_file="$case_dir/stdout.log"
	stderr_file="$case_dir/stderr.log"

	make_random_file "$input_file" 96
	test_begin "manifest_output"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" enc "$input_file" "$output_file" \
		501 16 --offset 10 --length 30 --manifest "$manifest_file"
	status=$?
	assert_success "$status" "manifest run should succeed"
	assert_file_empty "$stderr_file" "manifest run should not print stderr"
	assert_file_exists "$output_file" "manifest run should still create output"
	assert_file_exists "$manifest_file" "manifest file should be created"
	assert_contains "$manifest_file" "command=enc" \
		"manifest should store command"
	assert_contains "$manifest_file" "range_enabled=yes" \
		"manifest should store range flag"
	assert_contains "$manifest_file" "range_offset=10" \
		"manifest should store range offset"
	assert_contains "$manifest_file" "range_length=30" \
		"manifest should store range length"
	test_end
}

test_binary_and_exact_block_cases()
{
	case_dir=$(create_case_dir "binary-exact")
	input_file="$case_dir/input.bin"
	enc_file="$case_dir/encrypted.bin"
	dec_file="$case_dir/decrypted.bin"
	stdout_file="$case_dir/stdout.log"
	stderr_file="$case_dir/stderr.log"

	printf '\000\377\125\252\000\001\002\003\200\201\202\203' >"$input_file"
	make_random_file "$case_dir/exact.bin" 8192
	test_begin "binary_and_exact_block_cases"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" enc "$input_file" "$enc_file" 17 3
	status=$?
	assert_success "$status" "mixed binary encrypt should succeed"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" dec "$enc_file" "$dec_file" 17 3
	status=$?
	assert_success "$status" "mixed binary decrypt should succeed"
	assert_files_equal "$input_file" "$dec_file" \
		"mixed binary file should roundtrip"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" enc "$case_dir/exact.bin" \
		"$case_dir/exact.enc" 42 4096
	status=$?
	assert_success "$status" "exact-block encrypt should succeed"
	assert_files_different "$case_dir/exact.bin" "$case_dir/exact.enc" \
		"encrypted exact-block file should differ from input"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" dec "$case_dir/exact.enc" \
		"$case_dir/exact.dec" 42 4096
	status=$?
	assert_success "$status" "exact-block decrypt should succeed"
	assert_files_equal "$case_dir/exact.bin" "$case_dir/exact.dec" \
		"exact-block file should roundtrip"
	test_end
}

test_large_block_fallback()
{
	case_dir=$(create_case_dir "large-block")
	input_file="$case_dir/input.bin"
	enc_file="$case_dir/encrypted.bin"
	dec_file="$case_dir/decrypted.bin"
	stdout_file="$case_dir/stdout.log"
	stderr_file="$case_dir/stderr.log"

	make_text_file "$input_file"
	test_begin "large_block_fallback_path"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" enc "$input_file" "$enc_file" 77 70000000
	status=$?
	assert_success "$status" "very large block encrypt should succeed"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" dec "$enc_file" "$dec_file" 77 70000000
	status=$?
	assert_success "$status" "very large block decrypt should succeed"
	assert_files_equal "$input_file" "$dec_file" \
		"large-block fallback should preserve content"
	test_end
}

test_size_preservation()
{
	case_dir=$(create_case_dir "size-preservation")
	input_file="$case_dir/input.bin"
	enc_file="$case_dir/encrypted.bin"
	dec_file="$case_dir/decrypted.bin"
	stdout_file="$case_dir/stdout.log"
	stderr_file="$case_dir/stderr.log"
	input_size=12345

	make_random_file "$input_file" "$input_size"
	test_begin "size_preservation_on_encrypt_and_decrypt"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" enc "$input_file" "$enc_file" 5150 511
	status=$?
	assert_success "$status" "size-preserving encrypt should succeed"
	assert_file_size_equal "$enc_file" "$input_size" \
		"encrypted file should keep original size"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" dec "$enc_file" "$dec_file" 5150 511
	status=$?
	assert_success "$status" "size-preserving decrypt should succeed"
	assert_file_size_equal "$dec_file" "$input_size" \
		"decrypted file should keep original size"
	assert_files_equal "$input_file" "$dec_file" \
		"size-preserving flow should stay reversible"
	test_end
}

test_determinism_and_seed_sensitivity()
{
	case_dir=$(create_case_dir "determinism")
	input_file="$case_dir/input.bin"
	out_a="$case_dir/out-a.bin"
	out_b="$case_dir/out-b.bin"
	out_c="$case_dir/out-c.bin"
	stdout_file="$case_dir/stdout.log"
	stderr_file="$case_dir/stderr.log"

	make_random_file "$input_file" 4097
	test_begin "determinism_and_seed_sensitivity"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" enc "$input_file" "$out_a" 9001 64
	status=$?
	assert_success "$status" "first deterministic encrypt should succeed"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" enc "$input_file" "$out_b" 9001 64
	status=$?
	assert_success "$status" "second deterministic encrypt should succeed"
	assert_files_equal "$out_a" "$out_b" \
		"same input and same seed should produce same output"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" enc "$input_file" "$out_c" 9002 64
	status=$?
	assert_success "$status" "different-seed encrypt should succeed"
	assert_files_different "$out_a" "$out_c" \
		"different seed should change output"
	test_end
}

test_default_block_equivalence()
{
	case_dir=$(create_case_dir "default-block")
	input_file="$case_dir/input.bin"
	out_default="$case_dir/default.bin"
	out_explicit="$case_dir/explicit.bin"
	stdout_file="$case_dir/stdout.log"
	stderr_file="$case_dir/stderr.log"

	make_random_file "$input_file" 7000
	test_begin "default_block_matches_explicit_4096"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" enc "$input_file" "$out_default" 77
	status=$?
	assert_success "$status" "implicit default block encrypt should succeed"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" enc "$input_file" "$out_explicit" \
		77 4096
	status=$?
	assert_success "$status" "explicit default block encrypt should succeed"
	assert_files_equal "$out_default" "$out_explicit" \
		"default block should match explicit 4096"
	test_end
}

test_mode_synonyms_and_max_seed()
{
	case_dir=$(create_case_dir "mode-synonyms")
	input_file="$case_dir/input.bin"
	enc_file="$case_dir/encrypted.bin"
	dec_file="$case_dir/decrypted.bin"
	stdout_file="$case_dir/stdout.log"
	stderr_file="$case_dir/stderr.log"

	make_random_file "$input_file" 257
	test_begin "mode_synonyms_and_max_seed"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" encrypt "$input_file" "$enc_file" \
		4294967295 17
	status=$?
	assert_success "$status" "encrypt synonym should succeed"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" decrypt "$enc_file" "$dec_file" \
		4294967295 17
	status=$?
	assert_success "$status" "decrypt synonym should succeed"
	assert_files_equal "$input_file" "$dec_file" \
		"max-seed roundtrip should preserve content"
	test_end
}

test_paths_with_spaces()
{
	case_dir=$(create_case_dir "paths-with-spaces")
	space_dir="$case_dir/space dir"
	input_file="$space_dir/input file.bin"
	enc_file="$space_dir/output file.bin"
	dec_file="$space_dir/final file.bin"
	stdout_file="$case_dir/stdout.log"
	stderr_file="$case_dir/stderr.log"

	mkdir -p "$space_dir"
	make_random_file "$input_file" 513
	test_begin "paths_with_spaces"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" enc "$input_file" "$enc_file" 1234 7
	status=$?
	assert_success "$status" "encrypt with spaced paths should succeed"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" dec "$enc_file" "$dec_file" 1234 7
	status=$?
	assert_success "$status" "decrypt with spaced paths should succeed"
	assert_files_equal "$input_file" "$dec_file" \
		"spaced paths should not affect roundtrip"
	test_end
}

test_backend_equivalence()
{
	case_dir=$(create_case_dir "backend-equivalence")
	input_file="$case_dir/input.bin"
	make_out="$case_dir/make-single.enc"
	omp_out="$case_dir/make-openmp.enc"
	cmake_out="$case_dir/cmake-single.enc"
	stdout_file="$case_dir/stdout.log"
	stderr_file="$case_dir/stderr.log"

	make_random_file "$input_file" 1048576
	test_begin "backend_and_build_equivalence"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" enc "$input_file" "$make_out" 98765 4096
	status=$?
	assert_success "$status" "make single-thread encrypt should succeed"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_openmp" enc "$input_file" "$omp_out" 98765 4096
	status=$?
	assert_success "$status" "make OpenMP encrypt should succeed"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_cmake_single" enc "$input_file" "$cmake_out" 98765 4096
	status=$?
	assert_success "$status" "cmake single-thread encrypt should succeed"
	assert_files_equal "$make_out" "$omp_out" \
		"OpenMP and single-thread outputs should match"
	assert_files_equal "$make_out" "$cmake_out" \
		"Makefile and CMake outputs should match"
	test_end
}

test_multi_chunk_roundtrip()
{
	case_dir=$(create_case_dir "multi-chunk")
	input_file="$case_dir/input.bin"
	enc_file="$case_dir/encrypted.bin"
	dec_file="$case_dir/decrypted.bin"
	stdout_file="$case_dir/stdout.log"
	stderr_file="$case_dir/stderr.log"

	make_large_random_file "$input_file"
	test_begin "multi_chunk_roundtrip_over_64mib"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_openmp" enc "$input_file" "$enc_file" 2026 4096
	status=$?
	assert_success "$status" "large-file encrypt should succeed"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_openmp" dec "$enc_file" "$dec_file" 2026 4096
	status=$?
	assert_success "$status" "large-file decrypt should succeed"
	assert_files_equal "$input_file" "$dec_file" \
		"large file should roundtrip across chunk boundaries"
	test_end
}

test_image_mode_help_and_errors()
{
	case_dir=$(create_case_dir "image-mode-cli")
	input_file="$case_dir/input.png"
	output_file="$case_dir/output.png"
	bad_output="$case_dir/output.gif"
	stdout_file="$case_dir/stdout.log"
	stderr_file="$case_dir/stderr.log"

	make_png_file "$input_file"
	test_begin "image_mode_help_and_errors"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" --image --help
	status=$?
	assert_success "$status" "--help should succeed"
	assert_contains "$stdout_file" "Usage:" "--help should print usage"
	assert_file_empty "$stderr_file" "--help should not print stderr"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" --image "$input_file" "$output_file" nope
	status=$?
	assert_failure "$status" "invalid cell size should fail"
	assert_contains "$stderr_file" \
		"Error: cell size must be a decimal value >= 1." \
		"invalid cell size should print clear error"
	printf 'not-an-image\n' >"$case_dir/not-image.bin"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" --image "$case_dir/not-image.bin" \
		"$output_file"
	status=$?
	assert_failure "$status" "non-image input should fail"
	assert_contains "$stderr_file" "Error: unsupported image format." \
		"non-image input should print clear error"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" --image "$input_file" "$bad_output" 2
	status=$?
	assert_failure "$status" "unsupported image output should fail"
	assert_contains "$stderr_file" \
		"Error: unsupported image output format." \
		"unsupported image output should print clear error"
	test_end
}

test_image_mode_output_formats()
{
	case_dir=$(create_case_dir "image-mode-output")
	png_input="$case_dir/input.png"
	jpeg_input="$case_dir/input.jpg"
	bmp_input="$case_dir/input.bmp"
	png_output="$case_dir/output-from-png.png"
	jpeg_output="$case_dir/output-from-jpeg.jpg"
	bmp_output="$case_dir/output-from-bmp.bmp"
	signature_file="$case_dir/png.sig"
	bmp_signature="$case_dir/bmp.sig"
	jpeg_signature="$case_dir/jpeg.sig"
	signature_out="$case_dir/output.sig"
	stdout_file="$case_dir/stdout.log"
	stderr_file="$case_dir/stderr.log"

	make_png_file "$png_input"
	make_jpeg_file "$jpeg_input"
	make_bmp_file "$bmp_input"
	make_png_signature_file "$signature_file"
	make_bmp_signature_file "$bmp_signature"
	make_jpeg_signature_file "$jpeg_signature"
	test_begin "image_mode_output_formats"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" --image "$png_input" "$png_output" 2
	status=$?
	assert_success "$status" "png input should succeed"
	assert_file_empty "$stderr_file" "png input should not print stderr"
	assert_file_exists "$png_output" "png output should be created"
	dd if="$png_output" of="$signature_out" bs=1 count=8 2>/dev/null
	assert_files_equal "$signature_file" "$signature_out" \
		"png output should keep png signature"
	assert_files_different "$png_input" "$png_output" \
		"png output should differ from input"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" --image "$jpeg_input" "$jpeg_output" 2
	status=$?
	assert_success "$status" "jpeg input should succeed"
	assert_file_exists "$jpeg_output" "jpeg path should create jpeg output"
	dd if="$jpeg_output" of="$signature_out" bs=1 count=2 2>/dev/null
	assert_files_equal "$jpeg_signature" "$signature_out" \
		"jpeg output should keep jpeg signature"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" --image "$bmp_input" "$bmp_output" 2
	status=$?
	assert_success "$status" "bmp input should succeed"
	assert_file_exists "$bmp_output" "bmp path should create bmp output"
	dd if="$bmp_output" of="$signature_out" bs=1 count=2 2>/dev/null
	assert_files_equal "$bmp_signature" "$signature_out" \
		"bmp output should keep bmp signature"
	test_end
}

test_image_mode_build_equivalence()
{
	case_dir=$(create_case_dir "image-mode-build-eq")
	input_file="$case_dir/input.png"
	make_out="$case_dir/make.png"
	omp_out="$case_dir/openmp.png"
	cmake_out="$case_dir/cmake.png"
	stdout_file="$case_dir/stdout.log"
	stderr_file="$case_dir/stderr.log"

	make_png_file "$input_file"
	test_begin "image_mode_build_equivalence"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" --image "$input_file" "$make_out" 2
	status=$?
	assert_success "$status" "make single image mode should succeed"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_openmp" --image "$input_file" "$omp_out" 2
	status=$?
	assert_success "$status" "make OpenMP image mode should succeed"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_cmake_single" --image "$input_file" "$cmake_out" 2
	status=$?
	assert_success "$status" "cmake image mode should succeed"
	assert_files_equal "$make_out" "$omp_out" \
		"image mode output should match across make builds"
	assert_files_equal "$make_out" "$cmake_out" \
		"image mode output should match across make and cmake"
	test_end
}

test_video_mode_help_and_errors()
{
	case_dir=$(create_case_dir "video-mode-cli")
	input_file="$case_dir/input.mp4"
	output_file="$case_dir/output.mp4"
	bad_output="$case_dir/output.gif"
	stdout_file="$case_dir/stdout.log"
	stderr_file="$case_dir/stderr.log"

	make_mp4_file "$input_file"
	test_begin "video_mode_help_and_errors"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" --video --help
	status=$?
	assert_success "$status" "--help should succeed"
	assert_contains "$stdout_file" "Usage:" "--help should print usage"
	assert_file_empty "$stderr_file" "--help should not print stderr"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" --video "$input_file" "$output_file" nope
	status=$?
	assert_failure "$status" "invalid cell size should fail"
	assert_contains "$stderr_file" \
		"Error: cell size must be a decimal value >= 1." \
		"invalid cell size should print clear error"
	printf 'not-a-video\n' >"$case_dir/not-video.bin"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" --video "$case_dir/not-video.bin" \
		"$output_file"
	status=$?
	assert_failure "$status" "non-video input should fail"
	assert_contains "$stderr_file" \
		"Error: ffmpeg not found or video processing failed." \
		"non-video input should print clear error"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" --video "$input_file" "$bad_output" 2
	status=$?
	assert_failure "$status" "unsupported video output should fail"
	assert_contains "$stderr_file" \
		"Error: unsupported video output format." \
		"unsupported video output should print clear error"
	test_end
}

test_video_mode_output_formats()
{
	case_dir=$(create_case_dir "video-mode-output")
	mp4_input="$case_dir/input.mp4"
	mkv_input="$case_dir/input.mkv"
	mp4_output="$case_dir/output-from-mp4.mp4"
	mkv_output="$case_dir/output-from-mkv.mkv"
	mov_output="$case_dir/output-from-mp4.mov"
	probe_stdout="$case_dir/probe.stdout"
	probe_stderr="$case_dir/probe.stderr"
	stdout_file="$case_dir/stdout.log"
	stderr_file="$case_dir/stderr.log"

	make_mp4_file "$mp4_input"
	make_mkv_file "$mkv_input"
	test_begin "video_mode_output_formats"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" --video "$mp4_input" "$mp4_output" 2
	status=$?
	assert_success "$status" "mp4 input should succeed"
	assert_file_exists "$mp4_output" "mp4 output should be created"
	run_and_capture "$probe_stdout" "$probe_stderr" \
		ffprobe -v error -show_entries format=format_name "$mp4_output"
	status=$?
	assert_success "$status" "mp4 output should be probeable"
	assert_files_different "$mp4_input" "$mp4_output" \
		"mp4 output should differ from input"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" --video "$mkv_input" "$mkv_output" 2
	status=$?
	assert_success "$status" "mkv input should succeed"
	assert_file_exists "$mkv_output" "mkv output should be created"
	run_and_capture "$probe_stdout" "$probe_stderr" \
		ffprobe -v error -show_entries format=format_name "$mkv_output"
	status=$?
	assert_success "$status" "mkv output path should be probeable"
	assert_contains "$probe_stdout" "matroska,webm" \
		"video mode should emit mkv container"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" --video "$mp4_input" "$mov_output" 2
	status=$?
	assert_success "$status" "mov output should succeed"
	assert_file_exists "$mov_output" "mov output should be created"
	run_and_capture "$probe_stdout" "$probe_stderr" \
		ffprobe -v error -show_entries format=format_name "$mov_output"
	status=$?
	assert_success "$status" "mov output path should be probeable"
	assert_contains "$probe_stdout" "mov,mp4" \
		"video mode should emit mov container"
	test_end
}

test_video_mode_build_equivalence()
{
	case_dir=$(create_case_dir "video-mode-build-eq")
	input_file="$case_dir/input.mp4"
	make_out="$case_dir/make.mkv"
	omp_out="$case_dir/openmp.mkv"
	cmake_out="$case_dir/cmake.mkv"
	stdout_file="$case_dir/stdout.log"
	stderr_file="$case_dir/stderr.log"

	make_mp4_file "$input_file"
	test_begin "video_mode_build_equivalence"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_single" --video "$input_file" "$make_out" 2
	status=$?
	assert_success "$status" "make single video mode should succeed"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_make_openmp" --video "$input_file" "$omp_out" 2
	status=$?
	assert_success "$status" "make OpenMP video mode should succeed"
	run_and_capture "$stdout_file" "$stderr_file" \
		"$BIN_DIR/spx_cmake_single" --video "$input_file" "$cmake_out" 2
	status=$?
	assert_success "$status" "cmake video mode should succeed"
	assert_files_equal "$make_out" "$omp_out" \
		"video mode output should match across make builds"
	assert_files_equal "$make_out" "$cmake_out" \
		"video mode output should match across make and cmake"
	test_end
}

main()
{
	print_banner
	prepare_dirs
	build_make_single
	build_make_openmp
	build_cmake_single
	test_cli_usage
	test_cli_help_modes
	test_cli_version_modes
	test_cli_info_modes
	test_invalid_mode
	test_invalid_seed_and_block
	test_invalid_range_options
	test_invalid_preview_options
	test_missing_input_file
	test_same_input_output_rejected
	test_empty_file_roundtrip
	test_small_tail_roundtrips
	test_range_roundtrip_and_boundaries
	test_range_full_equivalence
	test_range_zero_length_noop
	test_dry_run_mode
	test_manifest_output
	test_binary_and_exact_block_cases
	test_large_block_fallback
	test_size_preservation
	test_determinism_and_seed_sensitivity
	test_default_block_equivalence
	test_mode_synonyms_and_max_seed
	test_paths_with_spaces
	test_backend_equivalence
	test_multi_chunk_roundtrip
	test_image_mode_help_and_errors
	test_image_mode_output_formats
	test_image_mode_build_equivalence
	test_video_mode_help_and_errors
	test_video_mode_output_formats
	test_video_mode_build_equivalence
	test_summary
}

main "$@"
