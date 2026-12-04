$filename = ".\CSVdata"
$source = ".\$filename.csv"

if (Test-Path -Path $source -PathType Leaf) {
    Write-Host "File exists, renaming to old."
    Rename-Item "$source" "$filename.old.txt"
} else {
    Write-Host "File does not exist."
}

timeout /t 3

New-Item -Path "$source" -ItemType File

