$file = ".\IfExists.txt"

if (Test-Path -Path $file -PathType Leaf) {
    Write-Host "File exists."
} else {
    Write-Host "File does not exist."
}

timeout /t 3
