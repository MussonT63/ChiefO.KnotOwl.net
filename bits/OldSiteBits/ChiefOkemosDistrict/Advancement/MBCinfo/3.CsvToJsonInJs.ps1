################################################################################
# ToDo:
# 	2025-03-08 Add a bit to Count the MBs for each MBC and put it first
################################################################################

# ==== Define the vars =========================================================
$MBCBaseFileName = "CouncilMeritBadgeCounselorListing"
$MBCinputFile    = ".\$MBCBaseFileName.csv"
$MBCdataOutput   = ".\$MBCBaseFileName-Data.js"

$MBCcount = 0 # reset the count

# Pull the report date
$ReportDateLine = (Select-String -Path $MBCinputFile -Pattern "Date Report Generated:").ToString()
$ReportDateArray = $ReportDateLine.split(":")
$ReportDate = $ReportDateArray[4]

# Get just the MBC lines
$MBC = Get-Content -Path $MBCinputFile | Select-Object -Skip 8 | ConvertFrom-Csv

# ==== Build the output data
    'const MBCs = [' | Out-File -FilePath $MBCdataOutput # First line
# One line per MBC!
Get-Content -Path .\CouncilMeritBadgeCounselorListing.csv | Select-Object -Skip 8 | ConvertFrom-Csv | ForEach {
    '["{0}","{1}","{2}"],' -f $_.lastname, $_.firstname, $_.awards | Out-File -Append -FilePath  $MBCdataOutput
    $MBCcount++
}
# Line with metrics (# of MBCs and report date
    "[`"`",`"`",`"{0} Merit Badge Counselors as of {1}`"],`n]" -f $MBCcount, $ReportDate | Out-File -Append -FilePath  $MBCdataOutput
    # '["","","{0} Merit Badge Counselors as of {1}"],' -f $MBCcount, $ReportDate | Out-File -Append -FilePath  $MBCdataOutput
    # ']' | Out-File -Append -FilePath  $MBCdataOutput # last line


################################################################################
# Changes:
# 	2025-03	Converted to PowerShell
################################################################################
