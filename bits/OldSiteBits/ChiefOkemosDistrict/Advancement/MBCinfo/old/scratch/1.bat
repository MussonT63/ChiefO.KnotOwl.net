set CSV=CouncilMeritBadgeCounselorListing.csv
grep -E -v "Crossroads|Yes|Report|Organization|From|authorized|firstname|\.\." %CSV% > 1-MBC.csv

set CSV=Roster_Report.csv
grep -E -v "Crossroads|Yes|Report|Organization|From|authorized|firstname|\.\." %CSV% > 1-Roster.csv
set CSV=1-Roster.csv
grep -E -v "District|Spin|Tenure" %CSV% > 2-Roster.csv
set CSV=2-Roster.csv
grep -E "Merit Badge Counselor" %CSV% > 3-Roster.csv
