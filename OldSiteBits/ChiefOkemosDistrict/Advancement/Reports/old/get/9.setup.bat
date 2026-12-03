::DetailedAdvancementReportCubScout_Data.csv
::DetailedAdvancementReportCubScout_DistrictTotals.csv
::DetailedAdvancementReportScoutsBSA_Data.csv
::DetailedAdvancementReportScoutsBSA_DistrictTotals.csv

@set BaseFilename=DetailedAdvancementReport

@set Source=%UserProfile%\Downloads\

copy %BaseFilename%*.csv %Source%
