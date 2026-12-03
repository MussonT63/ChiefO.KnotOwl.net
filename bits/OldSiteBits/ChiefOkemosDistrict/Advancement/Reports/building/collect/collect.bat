
@set BaseFilename=DetailedAdvancementReport

:: Collect the new downloads (and keep 2 old copies)
@set Source=%UserProfile%\Downloads\%BaseFilename%*.csv
@set Source=.\s\%BaseFilename%*.csv

@set CSda=%BaseFilename%CubScout_Data.csv
@set CSdt=%BaseFilename%CubScout_DistrictTotals.csv
@set SBda=%BaseFilename%ScoutsBSA_Data.csv
@set SBdt=%BaseFilename%ScoutsBSA_DistrictTotals.csv
@set VCda=%BaseFilename%Venturing_Data.csv
@set VCdt=%BaseFilename%Venturing_DistrictTotals.csv

::maybe this should be a foreach?

@if exist %Source% (
	echo found em
    REM Collect Cub Scout Data files
    @if exist %CSda%.old2 ( del %CSda%.old2 )
    @if exist %CSda%.old ( ren %CSda%.old %CSda%.old2 )
    @if exist %CSda% ( ren %CSda% %CSda%.old )

    @if exist %CSdt%.old2 ( del %CSdt%.old2 )
    @if exist %CSdt%.old ( ren %CSdt%.old %CSdt%.old2 )
    @if exist %CSdt% ( ren %CSdt% %CSdt%.old )

    REM Collect Scouts BSA Data files
    @if exist %SBda%.old2 ( del %SBda%.old2 )
    @if exist %SBda%.old ( ren %SBda%.old %SBda%.old2 )
    @if exist %SBda% ( ren %SBda% %SBda%.old )

    @if exist %SBdt%.old2 ( del %SBdt%.old2 )
    @if exist %SBdt%.old ( ren %SBdt%.old %SBdt%.old2 )
    @if exist %SBdt% ( ren %SBdt% %SBdt%.old )

    REM Collect Venturing Crew Data files
    @if exist %VCda%.old2 ( del %VCda%.old2 )
    @if exist %VCda%.old ( ren %VCda%.old %VCda%.old2 )
    @if exist %VCda% ( ren %VCda% %VCda%.old )

    @if exist %VCdt%.old2 ( del %VCdt%.old2 )
    @if exist %VCdt%.old ( ren %VCdt%.old %VCdt%.old2 )
    @if exist %VCdt% ( ren %VCdt% %VCdt%.old )

    move %Source% .
) else ( echo Source Files don't exist )

exit
