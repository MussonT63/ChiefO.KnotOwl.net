
$DataFile = "Advancement_Summary_YTDdata.js"

'const YTD = [' | Out-File -FilePath $DataFile # First line

# Files
$CubScout_DT  = "DetailedAdvancementReportCubScout_DistrictTotals.csv"
$ScoutsBSA_DT = "DetailedAdvancementReportScoutsBSA_DistrictTotals.csv"
$Venturing_DT = "DetailedAdvancementReportVenturing_DistrictTotals.csv"

# Get the report Date
# Get the Date of the exported data - but do it like the 3.ps1 file (all on one line)
$ReportDateLine = (Select-String -Path $ScoutsBSA_DT -Pattern "Date Report Generated:").ToString()
$ReportDateArray = $ReportDateLine.split(":")
$ReportDate = $ReportDateArray[4]
"  `"$ReportDate`"," | Out-File -Append -FilePath $DataFile

# CubScout DistrictTotals
$CSDT_bits = Get-Content -Path $CubScout_DT | Select-Object -Skip 9 | ConvertFrom-Csv
"  `"{0}`",`n  `"{1}`", `"{2}`", `"{3}`", `"{4}`", `"{5}`", `"{6}`", `"{7}`", `"{8}`"," -f "YTD", $CSDT_bits.lionytd, $CSDT_bits.tigerytd, $CSDT_bits.bobcatytd, $CSDT_bits.wolfytd, $CSDT_bits.bearytd, $CSDT_bits.webelosytd, $CSDT_bits.lightytd, $CSDT_bits.ranksytd | Out-File -Append -FilePath $DataFile

"  `"-line/field/i 10 blank- Note: Cub Scouts above, Scouts BSA below`"," | Out-File -Append -FilePath $DataFile

# ScoutsBSA DistrictTotals
$SBDT_bits = Get-Content -Path $ScoutsBSA_DT | Select-Object -Skip 9 | ConvertFrom-Csv
"  `"{0}`",`n  `"{1}`", `"{2}`", `"{3}`", `"{4}`", `"{5}`", `"{6}`", `"{7}`", `"{8}`", `"{9}`", `"{10}`"," -f "YTD", $SBDT_bits.scoutytd, $SBDT_bits.tenderfootytd, $SBDT_bits.secondclassytd, $SBDT_bits.firstclassytd, $SBDT_bits.starytd, $SBDT_bits.lifeytd, $SBDT_bits.eagleytd, $SBDT_bits.totalytd, $SBDT_bits.palmsytd, $SBDT_bits.meritbadgesytd | Out-File -Append -FilePath $DataFile

"  `"-line/field/i 22 blank- Note: Scouts BSA above, Venturing below`","  | Out-File -Append -FilePath $DataFile

# VenturCrew DistrictTotals
$VCDT_bits = Get-Content -Path $Venturing_DT | Select-Object -Skip 9 | ConvertFrom-Csv
"  `"{0}`",`n  `"{1}`", `"{2}`", `"{3}`", `"{4}`", `"{5}`"," -f "YTD", $VCDT_bits.venturingawardytd, $VCDT_bits.venturingdiscoveryawardytd, $VCDT_bits.venturingpathfinderawardytd, $VCDT_bits.venturingsummitawardytd, $VCDT_bits.totalytd | Out-File -Append -FilePath $DataFile

"]" | Out-File -Append -FilePath $DataFile

