
@set BaseFilename=DetailedAdvancementReport

:: Collect the new downloads (and keep 2 old copies)
@set Source=%UserProfile%\Downloads\%BaseFilename%*.csv

@set CSda=%BaseFilename%CubScout_Data.csv
@set CSdt=%BaseFilename%CubScout_DistrictTotals.csv
@set SBda=%BaseFilename%ScoutsBSA_Data.csv
@set SBdt=%BaseFilename%ScoutsBSA_DistrictTotals.csv

@if exist %Source% (
    @if exist %CSda%.old2 ( del %CSda%.old2 )
    @if exist %CSda%.old ( ren %CSda%.old %CSda%.old2 )
    @if exist %CSda% ( ren %CSda% %CSda%.old )

    @if exist %CSdt%.old2 ( del %CSdt%.old2 )
    @if exist %CSdt%.old ( ren %CSdt%.old %CSdt%.old2 )
    @if exist %CSdt% ( ren %CSdt% %CSdt%.old )

    @if exist %SBda%.old2 ( del %SBda%.old2 )
    @if exist %SBda%.old ( ren %SBda%.old %SBda%.old2 )
    @if exist %SBda% ( ren %SBda% %SBda%.old )

    @if exist %SBdt%.old2 ( del %SBdt%.old2 )
    @if exist %SBdt%.old ( ren %SBdt%.old %SBdt%.old2 )
    @if exist %SBdt% ( ren %SBdt% %SBdt%.old )

    @move %Source% .
)

pause
@set BaseFilename=DetailedAdvancementReport
@set Source=%UserProfile%\Downloads\
copy %BaseFilename%*.csv %Source%

