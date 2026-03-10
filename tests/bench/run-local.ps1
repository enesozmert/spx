$ErrorActionPreference = "Stop"

$RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot "..\\..")).Path
$Drive = "X:"
$RootSubst = "X:/"
$BenchRoot = "X:/tests/.bench/local"
$BuildRoot = "X:/tests/.bench/local/build"
$BinRoot = "X:/tests/.bench/local/bin"
$CaseRoot = "X:/tests/.bench/local/cases"
$ResultRoot = "X:/tests/.bench/local-results"
$RawFile = "X:/tests/.bench/local-results/benchmark.tsv"
$SummaryFile = "X:/tests/.bench/local-results/benchmark-summary.md"
$RunCount = 3

function Use-SubstDrive {
	cmd /c "subst $Drive /D" *> $null
	cmd /c "subst $Drive `"$RepoRoot`""
	if ($LASTEXITCODE -ne 0) {
		throw "subst failed"
	}
}

function Remove-SubstDrive {
	cmd /c "subst $Drive /D" *> $null
}

function Reset-BenchDirs {
	Remove-Item -Recurse -Force $BenchRoot -ErrorAction SilentlyContinue
	Remove-Item -Recurse -Force $ResultRoot -ErrorAction SilentlyContinue
	New-Item -ItemType Directory -Path $BuildRoot | Out-Null
	New-Item -ItemType Directory -Path $BinRoot | Out-Null
	New-Item -ItemType Directory -Path $CaseRoot | Out-Null
	New-Item -ItemType Directory -Path $ResultRoot | Out-Null
}

function Invoke-CMakeBuild {
	param(
		[string]$Name,
		[string[]]$ConfigureArgs
	)

	$BuildDir = Join-Path $BuildRoot $Name
	$BinaryPath = Join-Path $BinRoot ("spx_{0}.exe" -f $Name)
	$ConfigureLog = Join-Path $ResultRoot ("{0}.configure.log" -f $Name)
	$BuildLog = Join-Path $ResultRoot ("{0}.build.log" -f $Name)

	$args = @("-S", $RootSubst, "-B", $BuildDir, "-G", "MinGW Makefiles",
		"-DCMAKE_C_COMPILER=C:/MinGW/bin/gcc.exe") + $ConfigureArgs
	& cmake @args *> $ConfigureLog
	if ($LASTEXITCODE -ne 0) {
		throw "cmake configure failed for $Name"
	}
	& cmake --build $BuildDir *> $BuildLog
	if ($LASTEXITCODE -ne 0) {
		throw "cmake build failed for $Name"
	}
	Copy-Item (Join-Path $BuildDir "spx.exe") $BinaryPath -Force
	return $BinaryPath
}

function New-RandomFile {
	param(
		[string]$Path,
		[int]$SizeMiB
	)

	$rng = [System.Random]::new(42)
	$buffer = New-Object byte[] (1024 * 1024)
	$stream = [System.IO.File]::Open($Path,
		[System.IO.FileMode]::Create,
		[System.IO.FileAccess]::Write,
		[System.IO.FileShare]::None)
	try {
		for ($i = 0; $i -lt $SizeMiB; $i++) {
			$rng.NextBytes($buffer)
			$stream.Write($buffer, 0, $buffer.Length)
		}
	}
	finally {
		$stream.Dispose()
	}
}

function Get-MedianMs {
	param([double[]]$Values)

	$ordered = $Values | Sort-Object
	return [Math]::Round($ordered[[int]($ordered.Count / 2)], 2)
}

function Invoke-BenchmarkCase {
	param(
		[string]$Name,
		[string]$BinaryPath,
		[string]$InputPath,
		[string]$OutputPath,
		[string[]]$Arguments
	)

	$timings = @()
	$inputBytes = (Get-Item $InputPath).Length
	for ($run = 1; $run -le $RunCount; $run++) {
		Remove-Item $OutputPath -ErrorAction SilentlyContinue
		$stdoutFile = Join-Path $ResultRoot ("{0}.run{1}.stdout" -f $Name, $run)
		$stderrFile = Join-Path $ResultRoot ("{0}.run{1}.stderr" -f $Name, $run)
		$stopwatch = [System.Diagnostics.Stopwatch]::StartNew()
		& $BinaryPath @Arguments 1> $stdoutFile 2> $stderrFile
		$exitCode = $LASTEXITCODE
		$stopwatch.Stop()
		if ($exitCode -ne 0) {
			throw "benchmark case failed: $Name"
		}
		$timings += $stopwatch.Elapsed.TotalMilliseconds
	}

	$medianMs = Get-MedianMs -Values $timings
	$mibs = [Math]::Round(($inputBytes / 1MB) / ($medianMs / 1000.0), 2)
	"$Name`t$inputBytes`t$medianMs`t$mibs" | Add-Content $RawFile
	Write-Host ("{0}: {1} MiB/s ({2} ms)" -f $Name, $mibs, $medianMs)
}

function Write-Summary {
	param(
		[string]$DefaultBinary,
		[string]$ReleaseBinary
	)

	$defaultInfo = (& $DefaultBinary --info) -join "; "
	$releaseInfo = (& $ReleaseBinary --info) -join "; "
	@(
		"# SPX Local Benchmark Summary",
		"",
		"- Host: ``$env:COMPUTERNAME``",
		"- GCC: ``$((& gcc --version)[0])``",
		"- Default build info: ``$defaultInfo``",
		"- Release build info: ``$releaseInfo``",
		"",
		"| Scenario | Bytes | Median ms | MiB/s |",
		"| --- | ---: | ---: | ---: |"
	) | Set-Content $SummaryFile

	Get-Content $RawFile | Select-Object -Skip 1 | ForEach-Object {
		$parts = $_ -split "`t"
		"| {0} | {1} | {2} | {3} |" -f $parts[0], $parts[1], $parts[2],
			$parts[3]
	} | Add-Content $SummaryFile
}

try {
	Use-SubstDrive
	Reset-BenchDirs
	"scenario`tbytes`tmedian_ms`tmedian_mibs" | Set-Content $RawFile
	$defaultBinary = Invoke-CMakeBuild -Name "cmake_default" -ConfigureArgs @()
	$releaseBinary = Invoke-CMakeBuild -Name "cmake_release" -ConfigureArgs @(
		"-DCMAKE_BUILD_TYPE=Release"
	)
	$inputPath = Join-Path $CaseRoot "core-128m.bin"
	$outputPath = Join-Path $CaseRoot "core-output.bin"
	New-RandomFile -Path $inputPath -SizeMiB 128
	Invoke-BenchmarkCase -Name "cmake-default-core-128m-block4096" `
		-BinaryPath $defaultBinary -InputPath $inputPath -OutputPath $outputPath `
		-Arguments @("enc", $inputPath, $outputPath, "1071", "4096")
	Invoke-BenchmarkCase -Name "cmake-release-core-128m-block4096" `
		-BinaryPath $releaseBinary -InputPath $inputPath `
		-OutputPath $outputPath -Arguments @("enc", $inputPath, $outputPath,
		"1071", "4096")
	Invoke-BenchmarkCase -Name "cmake-default-core-128m-block16384" `
		-BinaryPath $defaultBinary -InputPath $inputPath -OutputPath $outputPath `
		-Arguments @("enc", $inputPath, $outputPath, "1071", "16384")
	Invoke-BenchmarkCase -Name "cmake-release-core-128m-block16384" `
		-BinaryPath $releaseBinary -InputPath $inputPath `
		-OutputPath $outputPath -Arguments @("enc", $inputPath, $outputPath,
		"1071", "16384")
	Write-Summary -DefaultBinary $defaultBinary -ReleaseBinary $releaseBinary
	Write-Host ""
	Write-Host "Summary file: $SummaryFile"
}
finally {
	Remove-SubstDrive
}
