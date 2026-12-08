$CSVfiles = @(
    'DetailedAdvancementReportCubScout_Data',
    'DetailedAdvancementReportCubScout_DistrictTotals',
    'DetailedAdvancementReportScoutsBSA_Data',
    'DetailedAdvancementReportScoutsBSA_DistrictTotals',
    'DetailedAdvancementReportVenturing_Data',
    'DetailedAdvancementReportVenturing_DistrictTotals'
)

foreach ($CSVfile in $CSVfiles) {
    Write-Output "                  Processing : $CSVfile.csv"
    $filename = "$CSVfile"
    $CSVfilename = "$filename.csv"
    $CSVfilenameOld1 = "$filename.old1.txt"
    $CSVfilenameOld2 = "$filename.old2.txt"
    $DownloadPath = ".\dl" # $DownloadPath = "$env:USERPROFILE\Downloads"
    $Source = "$DownloadPath\$CSVfilename"

    if (Test-Path -Path "$Source" -PathType Leaf) { # if exist
        if (Test-Path -Path ".\$CSVfilename" -PathType Leaf) { # if exist
            if (Test-Path -Path ".\$CSVfilenameOld1" -PathType Leaf) { # if exist
                if (Test-Path -Path ".\$CSVfilenameOld2" -PathType Leaf) { # if exist
                    Write-Host "File exists, delete it       : .\$CSVfilenameOld2"
                    Remove-Item -Path "$CSVfilenameOld2" -Force -ErrorAction SilentlyContinue
                } else { Write-Host "File does not exist, proceed : .\$CSVfilenameOld2" }
                Write-Host "File exists, rename to old2  : .\$CSVfilenameOld1"
                Rename-Item ".\$CSVfilenameOld1" "$CSVfilenameOld2"
            } else { Write-Host "File does not exist, proceed : .\$CSVfilenameOld1" }
            Write-Host "File exists, rename to old1  : .\$CSVfilename"
            Rename-Item ".\$CSVfilename" "$CSVfilenameOld1"
        } else { Write-Host "File does not exist, proceed : .\$CSVfilename" }
        Write-Host "File exists, collect it      : $Source"
        Move-Item -Path "$Source" -Destination "."
    } else { Write-Host "File does not exist, figure out why! : $Source" }

    # timeout /t 3
    # Set up for testing (ie create (or put back) the files...)
    if (-not (Test-Path -Path ".\$CSVfilename" -PathType Leaf)) { New-Item -Path  ".\$CSVfilename" -ItemType File | Out-Null } # create it if it doesn't exist
    if (-not (Test-Path -Path $Source          -PathType Leaf)) { Copy-Item -Path ".\$CSVfilename" -Destination "$Source" } # put it back for testing

}
