
@set filename=CouncilMeritBadgeCounselorListing
@if exist %filename%.tmp del %filename%.tmp

:: Collect a new download (and keep 2 old copies)
@set CSV=%filename%.csv
@set Source=%UserProfile%\Downloads\%CSV%
@if exist %Source% (
    @if exist %CSV%.old2 ( del %CSV%.old2 )
    @if exist %CSV%.old ( ren %CSV%.old %CSV%.old2 )
    @if exist %CSV% ( ren %CSV% %CSV%.old )
    @move %Source% .
)

exit

:: Extract the lines we want to publish
@set parsearg="eol=; tokens=2,3,14* delims=,"
::@for /F %parsearg% %%i in ('grep -E -v "Crossroads|Yes|Report|Organization|From|authorized|firstname|\.\.|Expired" %CSV%') do @echo %%i,%%j,%%k,%%l>> %filename%.tmp
:: Removed the YES filter to include the people that are Troop Only = Yes
@for /F %parsearg% %%i in ('grep -E -v "Crossroads|Report|Organization|From|authorized|firstname|\.\.|Expired" %CSV%') do @echo %%i,%%j,%%k,%%l>> %filename%.tmp

:: Grab the date of the report
@set parsearg="eol=; tokens=4 delims= "
@for /F %parsearg% %%i in ('grep "Date Report Generated" %CSV%') do @set ReportDate=%%i

:: Count the lines we want to publish and report on them
::@for /F "tokens=3" %%i IN ('find /c "," CouncilMeritBadgeCounselorListing.tmp') do @echo "MBCounselors","%%i">> %filename%.tmp
@for /F "tokens=3" %%i IN ('find /c "," CouncilMeritBadgeCounselorListing.tmp') do @echo "","","%%i Merit Badge Counselors as of %ReportDate%","">> %filename%.tmp

:: Wrap it all up in JSON.js format
						@echo const MBCs = [ > %filename%data.js
@for /f "delims=" %%i in (%filename%.tmp) do	@echo [%%i], >> %filename%data.js
						@echo ] >> %filename%data.js

:: Clean up
@if exist %filename%.tmp del %filename%.tmp
