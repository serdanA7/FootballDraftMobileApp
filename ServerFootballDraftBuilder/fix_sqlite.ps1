$ErrorActionPreference = "Stop"

$url = "https://raw.githubusercontent.com/simolus3/sqlite3.dart/main/sqlite3_flutter_libs/windows/bin/sqlite3.dll"
$destDir = "build/windows/runner/Debug"
$destFile = "$destDir/sqlite3.dll"

if (-not (Test-Path $destDir)) {
    echo "Creating directory $destDir..."
    New-Item -ItemType Directory -Force -Path $destDir
}

echo "Downloading sqlite3.dll from $url..."
try {
    Invoke-WebRequest -Uri $url -OutFile $destFile
    echo "Download complete: $destFile"
} catch {
    echo "Failed to download: $_"
    exit 1
}

if (Test-Path $destFile) {
    echo "Success! sqlite3.dll is present."
} else {
    echo "Error: File verification failed."
    exit 1
}
