
@set SourceData=DetailedAdvancementReportCubScout_Data

@grep -v -E ':^|\.\.^|This^|Troop' %SourceData%.csv > %SourceData%.tmp1

@copy %SourceData%.template.html %SourceData%.html

@set parsearg="eol=; tokens=1-26* delims=,"
@for /F %parsearg% %%b in ( %SourceData%.tmp1 ) do @(
  echo ^<tr^>^<td^>%%c^<td^>%%e^<td^>%%g^<td^>%%i^<td^>%%k^<td^>%%m^<td^>%%o^<td^>%%q^<td^>%%s^<td^>%%t >> %SourceData%.html
)
del %SourceData%.tmp1
