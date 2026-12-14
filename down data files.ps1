# Create Data folder if it doesn't exist
$DataFolder = Join-Path $PSScriptRoot "Data"

if (!(Test-Path $DataFolder)) {
    New-Item -ItemType Directory -Path $DataFolder | Out-Null
}

$Files = @(
    "https://pub-0f05631d243e4046993fc02ca7be9542.r2.dev/Wrath%20of%20the%20Lich%20King/patches/extras/patch-A.mpq",
    "https://pub-0f05631d243e4046993fc02ca7be9542.r2.dev/Wrath%20of%20the%20Lich%20King/patches/patch-B.mpq",
    "https://pub-0f05631d243e4046993fc02ca7be9542.r2.dev/Wrath%20of%20the%20Lich%20King/patches/patch-D.mpq",
    "https://pub-0f05631d243e4046993fc02ca7be9542.r2.dev/Wrath%20of%20the%20Lich%20King/patches/patch-E.mpq",
    "https://pub-0f05631d243e4046993fc02ca7be9542.r2.dev/Wrath%20of%20the%20Lich%20King/patches/patch-N.mpq",
    "https://pub-0f05631d243e4046993fc02ca7be9542.r2.dev/Wrath%20of%20the%20Lich%20King/patches/extras/patch-S.mpq"
)

foreach ($Url in $Files) {
    $FileName = Split-Path $Url -Leaf
    $Destination = Join-Path $DataFolder $FileName

    if (Test-Path $Destination) {
        Write-Host "Skipping $FileName (already exists)" -ForegroundColor Yellow
        continue
    }

    Write-Host "`nDownloading $FileName ..." -ForegroundColor Cyan

    & curl.exe `
        --location `
        --progress-bar `
        --output $Destination `
        $Url

    if ($LASTEXITCODE -eq 0) {
        Write-Host "Completed $FileName" -ForegroundColor Green
    }
    else {
        Write-Host "Failed $FileName" -ForegroundColor Red
    }
}

Write-Host "`nAll downloads processed." -ForegroundColor Green