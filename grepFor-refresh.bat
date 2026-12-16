:: Look for redirects
:: @grep -i -R refresh *.* | grep -E -v "OldSite|ps1|git|bat"

:: Look for <meta http-equiv=refresh content=3;>
@grep -i -R refresh *.* | grep -E -v "OldSite|ps1|git|bat|url"

timeout /t 9

