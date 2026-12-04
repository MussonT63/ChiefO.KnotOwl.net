$MBCBaseFileName = "CouncilMeritBadgeCounselorListing"
$MBCinputFile    = ".\$MBCBaseFileName.csv"

$Source="$env:userprofile\Downloads\$MBCinputFile"
$Source="./2.ps1"

# dir $Source

if ( Test-Path -Path $Source ) {
	"found it"
} else {
	"It's not there"
}

# New-Item -Path "path\to\your\file.txt" -ItemType File
# https://www.google.com/search?q=powershell+rename+file+if+exists&sca_esv=9214e60237169270&rlz=1C1CHBF_enUS1004US1004&sxsrf=AHTn8zo6_08NN7AKdR-c1P8tTt7VHVMA6g%3A1741464372389&ei=NKPMZ9mjF7-Hw8cPjOy6WA&oq=powershell+rename+file+if&gs_lp=Egxnd3Mtd2l6LXNlcnAiGXBvd2Vyc2hlbGwgcmVuYW1lIGZpbGUgaWYqAggAMgsQABiABBiRAhiKBTIGEAAYFhgeMgYQABgWGB4yBhAAGBYYHjIGEAAYFhgeMgYQABgWGB4yCxAAGIAEGIYDGIoFMggQABiABBiiBDIFEAAY7wVIrxVQlwVY4gxwAXgBkAEAmAGuAaAB1gKqAQMyLjG4AQHIAQD4AQGYAgSgAv8CwgIKEAAYsAMY1gQYR8ICDRAAGIAEGLADGEMYigXCAgoQABiABBgUGIcCwgIFEAAYgASYAwCIBgGQBgqSBwMzLjGgB6cV&sclient=gws-wiz-serp
# Rename-Item -Path "path\to\your\file.txt" -NewName "new_file_name.txt"
# Move-Item -Path <source file path> -Destination <destination path>
