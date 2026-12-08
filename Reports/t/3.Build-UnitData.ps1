
$OutputDataFile = "UnitData.html"

# Files
$CSdata = "DetailedAdvancementReportCubScout_Data.csv"
$BSdata = "DetailedAdvancementReportScoutsBSA_Data.csv"
$VSdata = "DetailedAdvancementReportVenturing_Data.csv"

# Get the Date of the exported data - this will be the <caption> of the associated table
$CSReportDate = (((Select-String -Path $CSdata -Pattern "Date Report Generated:").ToString()).split(":")[4]).Replace(' ', '')
$BSReportDate = (((Select-String -Path $BSdata -Pattern "Date Report Generated:").ToString()).split(":")[4]).Replace(' ', '')
$VSReportDate = (((Select-String -Path $VSdata -Pattern "Date Report Generated:").ToString()).split(":")[4]).Replace(' ', '')
				# Grab the line with "Date Report Generated:", Split on ":", Keep the 4th bit, get rid of spaces

$htmlTop = @"
<!DOCTYPE html>
<html>
<head>
  <meta http-equiv=refresh content=3;>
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
"@

"$htmlTop" | Out-File -FilePath $OutputDataFile

# CubScout Table start
"  <br>" | Out-File -Append -FilePath $OutputDataFile
"  <table>" | Out-File -Append -FilePath $OutputDataFile
"    <caption>Year to Date ( $CSReportDate ) Reported Advancements<br>for Cub Scout Packs</caption>" | Out-File -Append -FilePath $OutputDataFile
"    <tr><td>Unit<td>Lion<td>Tiger<td>Bobcat<td>Wolf<td>Bear<td>Webelos<td>Light<td>Total<td>#Youth" | Out-File -Append -FilePath $OutputDataFile
# CubScout data bits
Get-Content -Path $CSdata | Select-Object -Skip 9 | ConvertFrom-Csv | ForEach-Object {
	if ($_.organizationname -match "Chief Okemos 20" ) { return }
	Write-Output "$('    <tr><td>',$_.organizationname,'<td>',$_.lionytd,'<td>',$_.tigerytd,'<td>',$_.bobcatytd,'<td>',$_.wolfytd,'<td>',$_.bearytd,'<td>',$_.webelosytd,'<td>',$_.lightytd,'<td>',$_.ranksytd,'<td>',$_.youthqtt)" | Out-File -Append -FilePath $OutputDataFile
}
"  </table>" | Out-File -Append -FilePath $OutputDataFile
# CubScout Table end
#
# ScoutsBSA Table start
"  <br>" | Out-File -Append -FilePath $OutputDataFile
"  <table>" | Out-File -Append -FilePath $OutputDataFile
"    <caption>Year to Date ( $BSReportDate ) Reported Advancements<br>for Scouts BSA Troops</caption>" | Out-File -Append -FilePath $OutputDataFile
"    <tr><td>Unit<td>Scout<td>Tenderfoot<td>2nd Class<td>1st Class<td>Star<td>Life<td>Eagle<td>Total<td>Palms<td>MBs<td>#Youth" | Out-File -Append -FilePath $OutputDataFile
# ScoutsBSA data bits
Get-Content -Path $BSdata | Select-Object -Skip 9 | ConvertFrom-Csv | ForEach-Object {
	if ($_.organizationname -match "Chief Okemos 20" ) { return }
	if ($_.organizationname -match "Crew " ) { return }
	if ($_.organizationname -match "Pack " ) { return }
	Write-Output "$('    <tr><td>',$_.organizationname,'<td>',$_.scoutytd,'<td>',$_.tenderfootytd,'<td>',$_.secondclassytd,'<td>',$_.firstclassytd,'<td>',$_.starytd,'<td>',$_.lifeytd,'<td>',$_.eagleytd,'<td>',$_.totalytd,'<td>',$_.palmsytd,'<td>',$_.meritbadgesytd,'<td>',$_.youthqtt)" | Out-File -Append -FilePath $OutputDataFile
}
"  </table>" | Out-File -Append -FilePath $OutputDataFile
# ScoutsBSA Table end
#
# Venturning Table start
"  <br>" | Out-File -Append -FilePath $OutputDataFile
"  <table>" | Out-File -Append -FilePath $OutputDataFile
"    <caption>Year to Date ( $VSReportDate ) Reported Advancements<br>for Venturing Crews</caption>" | Out-File -Append -FilePath $OutputDataFile
"    <tr><td>Unit<td>Venturing<td>Discovery<td>Pathfinder<td>Summit<td>Total<td>#Youth" | Out-File -Append -FilePath $OutputDataFile
# Venturing data bits
Get-Content -Path $VSdata | Select-Object -Skip 9 | ConvertFrom-Csv | ForEach-Object {
	if ($_.organizationname -match "Chief Okemos 20" ) { return }
	Write-Output "$('    <tr><td>',$_.organizationname,'<td>',$_.venturingawardytd,'<td>',$_.venturingdiscoveryawardytd,'<td>',$_.venturingpathfinderawardytd,'<td>',$_.venturingsummitawardytd,'<td>',$_.totalytd,'<td>',$_.youthqtt)" | Out-File -Append -FilePath $OutputDataFile
}
"  </table> " | Out-File -Append -FilePath $OutputDataFile
# Venturning Table end

"</body>`n</html>" | Out-File -Append -FilePath $OutputDataFile
