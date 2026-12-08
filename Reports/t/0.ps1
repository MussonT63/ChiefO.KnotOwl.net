
$CsDR = 'DetailedAdvancementReportCubScout_Data'            # CubScoutDataReport
$CsDT = 'DetailedAdvancementReportCubScout_DistrictTotals'  # CubScoutDistrictTotals
$BsDR = 'DetailedAdvancementReportScoutsBSA_Data'           # BoyScoutDataReport
$BsDT = 'DetailedAdvancementReportScoutsBSA_DistrictTotals' # BoyScoutDistrictTotals
$VsDR = 'DetailedAdvancementReportVenturing_Data'           # VentureScoutDataReport
$VsDT = 'DetailedAdvancementReportVenturing_DistrictTotals' # VentureScoutDistrictTotals

$CSVfiles = @( $CsDR, $CsDT, $BsDR, $BsDT, $VsDR, $VsDT)
foreach ($CSVfile in $CSVfiles) {
    Write-Output "                  Processing : $CSVfile.csv"
    # Go get (but keep 2 old copies!) the new files!
}
