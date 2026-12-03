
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

:: Build the Data file
@echo const YTD = [> Advancement_Summary_YTDdata.js

:: Grab the date of the report
@set parsearg="eol=; tokens=4 delims= "
@for /F %parsearg% %%i in ('grep "Date Report Generated" %SBdt%') do @set ReportDate=%%i
@echo "%ReportDate%", >> Advancement_Summary_YTDdata.js

::pull apart the CS file and put it into the YTDdata.js file
:: Extract the lines we want to publish
@set parsearg="eol=; tokens=3,5,7,9,11,13,15,17,19,21 delims=,"
@for /F %parsearg% %%i in ('grep -E -v "Report|Crossroads|Organization|From|authorized|\.\." %CSdt%') do @(
    @echo "YTD", "%%i", "%%j", "%%k", "%%l", "%%m", "%%n", "%%o", "%%p", >> Advancement_Summary_YTDdata.js
)

@echo "", >> Advancement_Summary_YTDdata.js

::pull apart the SBdt file and put it into the YTDdata.js file
:: Extract the lines we want to publish
@set parsearg="eol=; tokens=3,5,7,9,11,13,15,17,19,21 delims=,"
@for /F %parsearg% %%i in ('grep -E -v "Report|Crossroads|Organization|From|authorized|\.\." %SBdt%') do @(
    @echo "YTD", "%%i", "%%j", "%%k", "%%l", "%%m", "%%n", "%%o", "%%p", "%%q", "%%r", >> Advancement_Summary_YTDdata.js
)

@echo ] >> Advancement_Summary_YTDdata.js

exit
pause

::=====================================================================
:: Build the Unit Level Report
@set SourceData=DetailedAdvancementReportScoutsBSA_Data
@set ReportName=UnitData

@grep -v -E :^|\.\.$^|This^|Pack %SourceData%.csv > %SourceData%.tmp1

@copy %ReportName%-headders.html %ReportName%.html

@set parsearg="eol=; tokens=1-26* delims=,"
@for /F %parsearg% %%b in ( %SourceData%.tmp1 ) do @(
  echo ^<tr^>^<td^>%%c^<td^>%%e^<td^>%%g^<td^>%%i^<td^>%%k^<td^>%%m^<td^>%%o^<td^>%%q^<td^>%%s^<td^>%%u^<td^>%%w^<td^>%%x >> %ReportName%.html
)
del %SourceData%.tmp1

::===Separate the Troop/Pack Tables===================================
  echo ^</table^>^<br^>^<table^> >> %ReportName%.html
::===Separate the Troop/Pack Tables===================================

@set SourceData=DetailedAdvancementReportCubScout_Data

@grep -v -E :^|\.\.$^|This^|Troop %SourceData%.csv > %SourceData%.tmp1

::@copy %SourceData%.template.html %SourceData%.html

@set parsearg="eol=; tokens=1-26* delims=,"
@for /F %parsearg% %%b in ( %SourceData%.tmp1 ) do @(
  echo ^<tr^>^<td^>%%c^<td^>%%e^<td^>%%g^<td^>%%i^<td^>%%k^<td^>%%m^<td^>%%o^<td^>%%q^<td^>%%s^<td^>%%t >> %ReportName%.html
)
del %SourceData%.tmp1

@type %ReportName%-footers.html >> %ReportName%.html

pause
::==This bit is for mocking the data back in place...==================
::@set BaseFilename=DetailedAdvancementReport
::@set Source=%UserProfile%\Downloads\
::copy %BaseFilename%*.csv %Source%

