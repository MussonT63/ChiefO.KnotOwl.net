################################################################################
# Get the District MBC list downloaded from my.Scouting, keep 2 previous copies
# By Tim Musson, 2026-12-04
################################################################################
# ToDo:
################################################################################

# ==== Define the vars =========================================================
$filename = "CSVdata"
$filename = "CouncilMeritBadgeCounselorListing"
$CSVfilename = "$filename.csv"
$CSVfilenameOld1 = "$filename.old1.txt"
$CSVfilenameOld2 = "$filename.old2.txt"
$DownloadPath = ".\dl"
$DownloadPath = "$env:USERPROFILE\Downloads"
$Source = "$DownloadPath\$CSVfilename"
                 # Old variables >>>   # $MBCBaseFileName = "CouncilMeritBadgeCounselorListing"
$MBCinputFile = "$CSVfilename"         # $MBCinputFile = ".\$MBCBaseFileName.csv"
$MBCdataOutput = ".\$filename-Data.js" # $MBCdataOutput = ".\$MBCBaseFileName-Data.js"
$MBCcount = 0 # reset the count

# ==== Archive then Collect the MBC list =======================================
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

# ==== Pull the report date ====================================================
$ReportDateLine = (Select-String -Path $MBCinputFile -Pattern "Date Report Generated:").ToString()
$ReportDateArray = $ReportDateLine.split(":")
$ReportDate = $ReportDateArray[4]

# ==== Get just the MBC lines ==================================================
$MBC = Get-Content -Path $MBCinputFile | Select-Object -Skip 8 | ConvertFrom-Csv

# ==== Build the output data ===================================================
    'const MBCs = [' | Out-File -FilePath $MBCdataOutput # First line
# One line per MBC!
Get-Content -Path .\CouncilMeritBadgeCounselorListing.csv | Select-Object -Skip 8 | ConvertFrom-Csv | ForEach {
    '["{0}","{1}","{2}-MBs - {3}"],' -f $_.lastname, $_.firstname, $_.mbcounciling, $_.awards | Out-File -Append -FilePath  $MBCdataOutput
    $MBCcount++
}
# ==== Line with metrics (# of MBCs and report date ============================
    "[`"`",`"`",`"{0} Merit Badge Counselors as of {1}`"],`n]" -f $MBCcount, $ReportDate | Out-File -Append -FilePath  $MBCdataOutput

# ==== Set up artifical source dl for testing ==================================
# timeout /t 3
# if (-not (Test-Path -Path $Source -PathType Leaf)) { Copy-Item -Path ".\$CSVfilename" -Destination "$Source" } # put it back for testing

################################################################################
# Changes:
#	2026-12    Converted to PowerShell
################################################################################
