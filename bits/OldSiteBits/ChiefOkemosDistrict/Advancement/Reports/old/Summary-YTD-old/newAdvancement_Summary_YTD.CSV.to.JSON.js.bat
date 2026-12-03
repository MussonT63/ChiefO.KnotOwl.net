
@set SourceFilename=SummaryAdvancementReport

:: Collect the new downloads (and keep 2 old copies)
@set Source=%UserProfile%\Downloads\%SourceFilename%*.csv
@set CS=%SourceFilename%CubScout.csv
@set SB=%SourceFilename%ScoutBSA.csv
@if exist %Source% (
    @if exist %CS%.old2 ( del %CS%.old2 )
    @if exist %CS%.old ( ren %CS%.old %CS%.old2 )
    @if exist %CS% ( ren %CS% %CS%.old )

    @if exist %SB%.old2 ( del %SB%.old2 )
    @if exist %SB%.old ( ren %SB%.old %SB%.old2 )
    @if exist %SB% ( ren %SB% %SB%.old )

    @move %Source% .
)

@echo const YTD = [> Advancement_Summary_YTDdata.js

:: Grab the date of the report
@set parsearg="eol=; tokens=4 delims= "
@for /F %parsearg% %%i in ('grep "Date Report Generated" %SB%') do @set ReportDate=%%i
@echo "%ReportDate%", >> Advancement_Summary_YTDdata.js

::pull apart the CS file and put it into the YTDdata.js file
:: Extract the lines we want to publish
@set parsearg="eol=; tokens=3,5,7,9,11,13,15,17,19,21 delims=,"
@for /F %parsearg% %%i in ('grep -E -v "Report|Crossroads|Organization|From|authorized|\.\." %CS%') do @(
    @echo "YTD", "%%i", "%%j", "%%k", "%%l", "%%m", "%%n", "%%o", "%%p", >> Advancement_Summary_YTDdata.js
)

@echo "", >> Advancement_Summary_YTDdata.js

::pull apart the SB file and put it into the YTDdata.js file
:: Extract the lines we want to publish
@set parsearg="eol=; tokens=3,5,7,9,11,13,15,17,19,21 delims=,"
@for /F %parsearg% %%i in ('grep -E -v "Report|Crossroads|Organization|From|authorized|\.\." %SB%') do @(
    @echo "YTD", "%%i", "%%j", "%%k", "%%l", "%%m", "%%n", "%%o", "%%p", "%%q", "%%r", >> Advancement_Summary_YTDdata.js
)

@echo ] >> Advancement_Summary_YTDdata.js
