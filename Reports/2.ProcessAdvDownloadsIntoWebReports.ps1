################################################################################
# Get & process the District Unit Advancement reports from my.Scouting
# By Tim Musson, 2026-12-04
################################################################################
# ToDo:
# 	Get the YTD Report date for each of the *sDR files for index.html
# 	Build CommitteeReport.html file
# 	ErrorChecking: Don't build the output data files if we can't get the DL files!
################################################################################

# Define the my.Scouting file downloads
$DownloadPath = "$env:USERPROFILE\Downloads" # $DownloadPath = ".\dl" # for Testing...
$CsDR = 'DetailedAdvancementReportCubScout_Data'            # CubScoutDataReport
$CsDT = 'DetailedAdvancementReportCubScout_DistrictTotals'  # CubScoutDistrictTotals
$BsDR = 'DetailedAdvancementReportScoutsBSA_Data'           # BoyScoutDataReport
$BsDT = 'DetailedAdvancementReportScoutsBSA_DistrictTotals' # BoyScoutDistrictTotals
$VsDR = 'DetailedAdvancementReportVenturing_Data'           # VentureScoutDataReport
$VsDT = 'DetailedAdvancementReportVenturing_DistrictTotals' # VentureScoutDistrictTotals

# Go get the new files and keep 2 old copies!
$CSVfiles = @( $CsDR, $CsDT, $BsDR, $BsDT, $VsDR, $VsDT)
foreach ($CSVfile in $CSVfiles) {
    Write-Output "                  Processing : $CSVfile.csv"
    $filename = "$CSVfile"
    $CSVfilename = "$filename.csv"
    $CSVfilenameOld1 = "$filename.old1.txt"
    $CSVfilenameOld2 = "$filename.old2.txt"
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

# Section 2
# Generate Advancement Summary js data file for the Reports DetailedAdvancementReport_Summary.html in ( "Advancement_Summary_YTDdata.js" )
$OutputDataFile_Summary = "Advancement_Summary_YTDdata.js"

'const YTD = [' | Out-File -FilePath $OutputDataFile_Summary # First line

# Get the report Date (possibly grab it for each data source file?)
$ReportDate = (((Select-String -Path "$BsDR.csv" -Pattern "Date Report Generated:").ToString()).split(":")[4]).Replace(' ', '')
"  `"$ReportDate - YTD`"," | Out-File -Append -FilePath $OutputDataFile_Summary

# CubScout DistrictTotals
$CsDT_bits = Get-Content -Path "$CsDT.csv" | Select-Object -Skip 9 | ConvertFrom-Csv
"  `"{0}`",`n  `"{1}`", `"{2}`", `"{3}`", `"{4}`", `"{5}`", `"{6}`", `"{7}`", `"{8}`"," -f "$ReportDate - YTD", $CsDT_bits.lionytd, $CsDT_bits.tigerytd, $CsDT_bits.bobcatytd, $CsDT_bits.wolfytd, $CsDT_bits.bearytd, $CsDT_bits.webelosytd, $CsDT_bits.lightytd, $CsDT_bits.ranksytd | Out-File -Append -FilePath $OutputDataFile_Summary

"  `"-line/field/i 10 blank- Note: Cub Scouts above, Scouts BSA below`"," | Out-File -Append -FilePath $OutputDataFile_Summary

# ScoutsBSA DistrictTotals
$BsDT_bits = Get-Content -Path "$BsDT.csv" | Select-Object -Skip 9 | ConvertFrom-Csv
"  `"{0}`",`n  `"{1}`", `"{2}`", `"{3}`", `"{4}`", `"{5}`", `"{6}`", `"{7}`", `"{8}`", `"{9}`", `"{10}`"," -f "$ReportDate - YTD", $BsDT_bits.scoutytd, $BsDT_bits.tenderfootytd, $BsDT_bits.secondclassytd, $BsDT_bits.firstclassytd, $BsDT_bits.starytd, $BsDT_bits.lifeytd, $BsDT_bits.eagleytd, $BsDT_bits.totalytd, $BsDT_bits.palmsytd, $BsDT_bits.meritbadgesytd | Out-File -Append -FilePath $OutputDataFile_Summary

"  `"-line/field/i 22 blank- Note: Scouts BSA above, Venturing below`","  | Out-File -Append -FilePath $OutputDataFile_Summary

# VenturCrew DistrictTotals
$VsDT_bits = Get-Content -Path "$VsDT.csv" | Select-Object -Skip 9 | ConvertFrom-Csv
"  `"{0}`",`n  `"{1}`", `"{2}`", `"{3}`", `"{4}`", `"{5}`"," -f "$ReportDate - YTD", $VsDT_bits.venturingawardytd, $VsDT_bits.venturingdiscoveryawardytd, $VsDT_bits.venturingpathfinderawardytd, $VsDT_bits.venturingsummitawardytd, $VsDT_bits.totalytd | Out-File -Append -FilePath $OutputDataFile_Summary

"]" | Out-File -Append -FilePath $OutputDataFile_Summary

# Build the District Committee Report data file
$OutputDataFile_CommitteeSummary = "CommitteeReport-Advancement_Summary_YTDdata.js"
'const YTD = [' | Out-File -FilePath $OutputDataFile_CommitteeSummary # First line
"  `"$ReportDate - YTD`"," | Out-File -Append -FilePath $OutputDataFile_CommitteeSummary
"  `"{0}`"," -f $CsDT_bits.ranksytd | Out-File -Append -FilePath $OutputDataFile_CommitteeSummary
"  `"{0}`", `"{1}`", `"{2}`"," -f $BsDT_bits.totalytd, $BsDT_bits.meritbadgesytd, $BsDT_bits.eagleytd | Out-File -Append -FilePath $OutputDataFile_CommitteeSummary
"  `"{0}`"" -f $VsDT_bits.totalytd | Out-File -Append -FilePath $OutputDataFile_CommitteeSummary
"]" | Out-File -Append -FilePath $OutputDataFile_CommitteeSummary

# Section 3
# Generate the Unit Data report with each unit's info
$OutputDataFile_UnitData = "DetailedAdvancementReport.html"

# Get the Date of the exported data - this will be the <caption> of the associated table
$CSReportDate = (((Select-String -Path "$CsDR.csv" -Pattern "Date Report Generated:").ToString()).split(":")[4]).Replace(' ', '')
$BSReportDate = (((Select-String -Path "$BsDR.csv" -Pattern "Date Report Generated:").ToString()).split(":")[4]).Replace(' ', '')
$VSReportDate = (((Select-String -Path "$VsDR.csv" -Pattern "Date Report Generated:").ToString()).split(":")[4]).Replace(' ', '')
				# Grab the line with "Date Report Generated:", Split on ":", Keep the 4th bit, get rid of spaces

$htmlTop = @"
<!DOCTYPE html>
<html>
<head>
  <link rel="stylesheet" type="text/css" href="/css/KnotOwl.css">
  <link rel="stylesheet" type="text/css" href="/css/menu.css">
  <style>
    table { overflow: hidden; }
    table, th, td { border-collapse: collapse; border: 1px solid black; text-align: center; white-space: nowrap; position: relative; }
    th, td { padding-left: 4px; padding-right: 4px; }
    center { font-weight: bold; }
    caption { font-weight: bold; background-color: lightgrey; }
    tr:first-child { background-color: lightgrey; }
    td:hover::before, td:hover::after  { background-color: lightgreen; content: ""; position: absolute; }
    /*Row*/
    td:hover::before { height: 100%;    left: -5000px; top: 0;      width: 10000px; z-index: -2; }
    /*Column*/
    td:hover::after  { height: 10000px; left: 0;       top: -5000px; width: 100%;   z-index: -1; }
  </style>
  <title>Unit Specific Data</title>
</head>
<body>
  <script type="text/javascript" src="/js/menu.Bar.js"></script>
"@

"$htmlTop" | Out-File -FilePath $OutputDataFile_UnitData

# CubScout Table start
"  <br>" | Out-File -Append -FilePath $OutputDataFile_UnitData
"  <table>" | Out-File -Append -FilePath $OutputDataFile_UnitData
"    <caption>Year to Date ( $CSReportDate ) Reported Advancements<br>for Cub Scout Packs</caption>" | Out-File -Append -FilePath $OutputDataFile_UnitData
"    <tr><td>Unit<td>Lion<td>Tiger<td>Bobcat<td>Wolf<td>Bear<td>Webelos<td>Light<td>Total<td>#Youth" | Out-File -Append -FilePath $OutputDataFile_UnitData
# CubScout data bits
Get-Content -Path "$CsDR.csv" | Select-Object -Skip 9 | ConvertFrom-Csv | ForEach-Object {
	if ($_.organizationname -match "Chief Okemos 20" ) { return }
	Write-Output "$('    <tr><td>',$_.organizationname,'<td>',$_.lionytd,'<td>',$_.tigerytd,'<td>',$_.bobcatytd,'<td>',$_.wolfytd,'<td>',$_.bearytd,'<td>',$_.webelosytd,'<td>',$_.lightytd,'<td>',$_.ranksytd,'<td>',$_.youthqtt)" | Out-File -Append -FilePath $OutputDataFile_UnitData
}
"  </table>" | Out-File -Append -FilePath $OutputDataFile_UnitData
# CubScout Table end

# ScoutsBSA Table start
"  <br>" | Out-File -Append -FilePath $OutputDataFile_UnitData
"  <table>" | Out-File -Append -FilePath $OutputDataFile_UnitData
"    <caption>Year to Date ( $BSReportDate ) Reported Advancements<br>for Scouts BSA Troops</caption>" | Out-File -Append -FilePath $OutputDataFile_UnitData
"    <tr><td>Unit<td>Scout<td>Tenderfoot<td>2nd Class<td>1st Class<td>Star<td>Life<td>Eagle<td>Total<td>Palms<td>MBs<td>#Youth" | Out-File -Append -FilePath $OutputDataFile_UnitData
# ScoutsBSA data bits
Get-Content -Path "$BsDR.csv" | Select-Object -Skip 9 | ConvertFrom-Csv | ForEach-Object {
	if ($_.organizationname -match "Chief Okemos 20" ) { return }
	if ($_.organizationname -match "Crew " ) { return }
	if ($_.organizationname -match "Pack " ) { return }
	Write-Output "$('    <tr><td>',$_.organizationname,'<td>',$_.scoutytd,'<td>',$_.tenderfootytd,'<td>',$_.secondclassytd,'<td>',$_.firstclassytd,'<td>',$_.starytd,'<td>',$_.lifeytd,'<td>',$_.eagleytd,'<td>',$_.totalytd,'<td>',$_.palmsytd,'<td>',$_.meritbadgesytd,'<td>',$_.youthqtt)" | Out-File -Append -FilePath $OutputDataFile_UnitData
}
"  </table>" | Out-File -Append -FilePath $OutputDataFile_UnitData
# ScoutsBSA Table end

# Venturning Table start
"  <br>" | Out-File -Append -FilePath $OutputDataFile_UnitData
"  <table>" | Out-File -Append -FilePath $OutputDataFile_UnitData
"    <caption>Year to Date ( $VSReportDate ) Reported Advancements<br>for Venturing Crews</caption>" | Out-File -Append -FilePath $OutputDataFile_UnitData
"    <tr><td>Unit<td>Venturing<td>Discovery<td>Pathfinder<td>Summit<td>Total<td>#Youth" | Out-File -Append -FilePath $OutputDataFile_UnitData
# Venturing data bits
Get-Content -Path "$VsDR.csv" | Select-Object -Skip 9 | ConvertFrom-Csv | ForEach-Object {
	if ($_.organizationname -match "Chief Okemos 20" ) { return }
	Write-Output "$('    <tr><td>',$_.organizationname,'<td>',$_.venturingawardytd,'<td>',$_.venturingdiscoveryawardytd,'<td>',$_.venturingpathfinderawardytd,'<td>',$_.venturingsummitawardytd,'<td>',$_.totalytd,'<td>',$_.youthqtt)" | Out-File -Append -FilePath $OutputDataFile_UnitData
}
"  </table> " | Out-File -Append -FilePath $OutputDataFile_UnitData
# Venturning Table end

'  <script type="text/javascript" src="/js/site.Location.js"></script> <!-- display where this came from -->' | Out-File -Append -FilePath $OutputDataFile_UnitData
"</body>`n</html>" | Out-File -Append -FilePath $OutputDataFile_UnitData

################################################################################
# Changes:
#	2026-12    Converted to PowerShell
################################################################################
