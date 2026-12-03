
@set SourceData=DetailedAdvancementReportScoutsBSA_Data
@set ReportName=UnitData

@grep -v -E :^|\.\.$^|This^|Pack %SourceData%.csv > %SourceData%.tmp1

@copy %ReportName%-headders.html %ReportName%.html

@set parsearg="eol=; tokens=1-26* delims=,"
@for /F %parsearg% %%b in ( %SourceData%.tmp1 ) do @(
  echo ^<tr^>^<td^>%%c^<td^>%%e^<td^>%%g^<td^>%%i^<td^>%%k^<td^>%%m^<td^>%%o^<td^>%%q^<td^>%%s^<td^>%%u^<td^>%%w^<td^>%%x >> %ReportName%.html
)
del %SourceData%.tmp1

::=====================================================================
  echo ^</table^>^<br^>^<table^> >> %ReportName%.html
::=====================================================================

@set SourceData=DetailedAdvancementReportCubScout_Data

@grep -v -E :^|\.\.$^|This^|Troop %SourceData%.csv > %SourceData%.tmp1

::@copy %SourceData%.template.html %SourceData%.html

@set parsearg="eol=; tokens=1-26* delims=,"
@for /F %parsearg% %%b in ( %SourceData%.tmp1 ) do @(
  echo ^<tr^>^<td^>%%c^<td^>%%e^<td^>%%g^<td^>%%i^<td^>%%k^<td^>%%m^<td^>%%o^<td^>%%q^<td^>%%s^<td^>%%t >> %ReportName%.html
)
del %SourceData%.tmp1

@type %ReportName%-footers.html >> %ReportName%.html
