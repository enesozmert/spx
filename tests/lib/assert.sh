#!/bin/sh

TEST_TOTAL=0
TEST_FAILED=0
CURRENT_FAILED=0
CURRENT_NAME=""

test_begin()
{
	TEST_TOTAL=$((TEST_TOTAL + 1))
	CURRENT_FAILED=0
	CURRENT_NAME=$1
	printf '\n[%02d] %s\n' "$TEST_TOTAL" "$CURRENT_NAME"
}

test_ok()
{
	printf '  ok   %s\n' "$1"
}

test_fail()
{
	printf '  fail %s\n' "$1"
	CURRENT_FAILED=1
}

assert_success()
{
	code=$1
	message=$2
	if [ "$code" -eq 0 ]; then
		test_ok "$message"
	else
		test_fail "$message (exit=$code)"
	fi
}

assert_failure()
{
	code=$1
	message=$2
	if [ "$code" -ne 0 ]; then
		test_ok "$message"
	else
		test_fail "$message (exit=$code)"
	fi
}

assert_contains()
{
	file=$1
	text=$2
	message=$3
	if grep -Fq "$text" "$file"; then
		test_ok "$message"
	else
		test_fail "$message"
	fi
}

assert_file_exists()
{
	file=$1
	message=$2
	if [ -f "$file" ]; then
		test_ok "$message"
	else
		test_fail "$message"
	fi
}

assert_file_missing()
{
	file=$1
	message=$2
	if [ ! -e "$file" ]; then
		test_ok "$message"
	else
		test_fail "$message"
	fi
}

assert_file_empty()
{
	file=$1
	message=$2
	if [ ! -s "$file" ]; then
		test_ok "$message"
	else
		test_fail "$message"
	fi
}

assert_files_equal()
{
	left=$1
	right=$2
	message=$3
	if cmp -s "$left" "$right"; then
		test_ok "$message"
	else
		test_fail "$message"
	fi
}

assert_files_different()
{
	left=$1
	right=$2
	message=$3
	if cmp -s "$left" "$right"; then
		test_fail "$message"
	else
		test_ok "$message"
	fi
}

assert_file_size_equal()
{
	file=$1
	expected=$2
	message=$3
	actual=$(wc -c <"$file")
	if [ "$actual" -eq "$expected" ]; then
		test_ok "$message"
	else
		test_fail "$message (expected=$expected actual=$actual)"
	fi
}

run_and_capture()
{
	stdout_file=$1
	stderr_file=$2
	shift 2
	"$@" >"$stdout_file" 2>"$stderr_file"
	return $?
}

test_end()
{
	if [ "$CURRENT_FAILED" -eq 0 ]; then
		printf '  => PASS\n'
	else
		printf '  => FAIL\n'
		TEST_FAILED=$((TEST_FAILED + 1))
	fi
}

test_summary()
{
	passed=$((TEST_TOTAL - TEST_FAILED))
	printf '\nSummary: %d passed, %d failed, %d total\n' \
		"$passed" "$TEST_FAILED" "$TEST_TOTAL"
	[ "$TEST_FAILED" -eq 0 ]
}
