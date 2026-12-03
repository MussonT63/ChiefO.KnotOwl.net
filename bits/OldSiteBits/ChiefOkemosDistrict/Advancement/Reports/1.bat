
@set BaseFilename=DetailedAdvancementReport

:: Collect the new downloads (and keep 2 old copies)
@set Source=%UserProfile%\Downloads\%BaseFilename%*.csv

@set CSda=%BaseFilename%CubScout_Data.csv
@set CSdt=%BaseFilename%CubScout_DistrictTotals.csv
@set SBda=%BaseFilename%ScoutsBSA_Data.csv
@set SBdt=%BaseFilename%ScoutsBSA_DistrictTotals.csv
@set VCda=%BaseFilename%Venturing_Data.csv
@set VCdt=%BaseFilename%Venturing_DistrictTotals.csv

goto :Skip

@if exist %Source% (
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

    @move %Source% .
) else ( echo Source Files don't exist )

:Skip

:: Build the Data file
@set DataFile=Advancement_Summary_YTDdata.js
@echo const YTD = [> %DataFile%

:: Grab the date of the report
@set parsearg="eol=; tokens=4 delims= "
@for /F %parsearg% %%i in ('grep "Date Report Generated" %SBdt%') do @set ReportDate=%%i
@echo "%ReportDate%", >> %DataFile%

@set parsearg="eol=; tokens=3,5,7,9,11,13,15,17,19,21 delims=,"
::pull apart the CS file and put it into the YTDdata.js file
:: Extract the lines we want to publish
@for /F %parsearg% %%i in ('grep -E -v "Report|Crossroads|Organization|From|authorized|\.\." %CSdt%') do @(
    @echo "YTD", >> %DataFile%
    @echo %%i, %%j, %%k, %%l, %%m, %%n, %%o, %%p, >> %DataFile%
)

@echo "-line 10 blank- Note: Cub Scouts above, Scouts BSA below", >> %DataFile%

::pull apart the SBdt file and put it into the YTDdata.js file
:: Extract the lines we want to publish
@for /F %parsearg% %%i in ('grep -E -v "Report|Crossroads|Organization|From|authorized|\.\." %SBdt%') do @(
    @echo "YTD", >> %DataFile%
    @echo %%i, %%j, %%k, %%l, %%m, %%n, %%o, %%p, %%q, %%r, >> %DataFile%
)

@echo "-line 22 blank- Note: Scouts BSA above, Venturing below", >> %DataFile%

::pull apart the VCdt file and put it into the YTDdata.js file
:: Extract the lines we want to publish
@for /F %parsearg% %%i in ('grep -E -v "Report|Crossroads|Organization|From|authorized|\.\." %VCdt%') do @(
    @echo "YTD", >> %DataFile%
    @echo %%l, %%i, %%j, %%k, %%m, >> %DataFile%
)

@echo ] >> %DataFile%

