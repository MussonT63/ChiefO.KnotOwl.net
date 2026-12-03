#!perl -w 
use strict;
use warnings;

my ( $ScoutsBSAYTD, $CubScoutYTD, $VenturingYTD, $HTMLheadder, $HTMLfooter, );
# dts(); # Set up Date junk
# open(myHTMLoutput, ">StripYTD.html");
open(myHTMLoutput, ">UnitData.html");

getYearToDate();
HTMLheadder();
ProcessPacks();
ProcessTroops();
ProcessVenturing();
# print myHTMLoutput "<p>$dtsName";
HTMLfooter();

sub ProcessVenturing {
    print myHTMLoutput "<table> <tr> <th colspan=12 bgcolor=#fff> $VenturingYTD </th> </tr> </table>\n<table>\n";
    open (DataFile, "DetailedAdvancementReportVenturing_Data.csv");
    LINE: while (<DataFile>) { chomp;
        next LINE if /:/; next LINE if /^\.\.$/; next LINE if /This/;
        next LINE if /Troop/;
        my @t = split(',');
        next LINE if $t[1] =~ /Chief Okemos 20/;
        $t[1] =~ s/"//g; # Strip quotes from unit name
        $t[3] =~ s/_Award_YTD//; $t[5] =~ s/_Award_YTD//; $t[7] =~ s/_Award_YTD//; $t[9] =~ s/_Award_YTD//; $t[11] =~ s/_YTD//; # strip "_YTD"
        $t[12] =~ s/_Total//; # a little wording edit
        print myHTMLoutput "    <tr><td>$t[1]\t<td>$t[9]\t<td>$t[3]\t<td>$t[5]\t<td>$t[7]\t<td>$t[11]<td>$t[12]\n";
    }
    print myHTMLoutput "  </table><br>";
}

sub ProcessTroops {
    print myHTMLoutput "<table> <tr> <th colspan=12 bgcolor=#fff> $ScoutsBSAYTD </th> </tr> </table>\n<table>\n";
    open (DataFile, "DetailedAdvancementReportScoutsBSA_Data.csv");
    LINE: while (<DataFile>) { chomp;
        next LINE if /:/; next LINE if /^\.\.$/; next LINE if /This/;
        next LINE if /Pack/;
        next LINE if /Crew/;
        my @t = split(',');
        next LINE if $t[1] =~ /Chief Okemos 20/;
        $t[1] =~ s/"//g; # Strip quotes from unit name
        $t[3] =~ s/_YTD//; $t[5] =~ s/_YTD//; $t[7] =~ s/_YTD//; $t[9] =~ s/_YTD//; $t[11] =~ s/_YTD//; # strip "_YTD"
        $t[13] =~ s/_YTD//; $t[15] =~ s/_YTD//; $t[17] =~ s/_YTD//; $t[19] =~ s/_YTD//; $t[21] =~ s/_YTD//; # strip "_YTD"
        $t[22] =~ s/_Total//; # a little wording edit
        print myHTMLoutput "    <tr><td>$t[1]\t<td>$t[3]\t<td>$t[5]\t<td>$t[7]\t<td>$t[9]\t<td>$t[11]\t<td>$t[13]\t<td>$t[15]\t<td>$t[17]\t<td>$t[19]\t<td>$t[21]\t<td>$t[22]\n";
    }
    print myHTMLoutput "  </table><br>";
}

sub ProcessPacks {
    print myHTMLoutput "<table> <tr> <th colspan=12 bgcolor=#fff> $CubScoutYTD </th> </tr> </table>\n<table>\n";
    open (DataFile, "DetailedAdvancementReportCubScout_Data.csv");
    LINE: while (<DataFile>) { chomp;
        next LINE if /:/; next LINE if /^\.\.$/; next LINE if /This/;
        next LINE if /Troop/;
        my @t = split(',');
        next LINE if $t[1] =~ /Chief Okemos 20/;
        $t[1] =~ s/"//g; # Strip quotes from unit name
        $t[3] =~ s/_YTD//; $t[5] =~ s/_YTD//; $t[7] =~ s/_YTD//; $t[9] =~ s/_YTD//; # strip "_YTD"
        $t[11] =~ s/_YTD//; $t[13] =~ s/_YTD//; $t[15] =~ s/_YTD//; $t[17] =~ s/_YTD//; # strip "_YTD"
        $t[18] =~ s/_Total//; # a little wording edit
        print myHTMLoutput "    <tr><td>$t[1]\t<td>$t[3]\t<td>$t[5]\t<td>$t[7]\t<td>$t[9]\t<td>$t[11]\t<td>$t[13]\t<td>$t[15]\t<td>$t[17]\t<td>$t[18]\n";
    }
    print myHTMLoutput "  </table><br>\n";
}

sub getYearToDate {
    open (DataFile, "DetailedAdvancementReportVenturing_Data.csv");
    LINE: while (<DataFile>) { chomp;
        if (/^Date Report Generated/ .. /$/) { # get just the date..
            my @t = split(':');
            $VenturingYTD = "Year To Date ($t[1]) Reported Advancements<br>for Venturing Crews";
        }
    }
    open (DataFile, "DetailedAdvancementReportScoutsBSA_Data.csv");
    LINE: while (<DataFile>) { chomp;
        if (/^Date Report Generated/ .. /$/) { # get just the date..
            my @t = split(':');
            $ScoutsBSAYTD = "Year To Date ($t[1]) Reported Advancmenets<br>for Scouts BSA Troops";
        }
    }
    close DataFile;
    open (DataFile, "DetailedAdvancementReportCubScout_Data.csv");
    LINE: while (<DataFile>) { chomp;
        if (/^Date Report Generated/ .. /$/) { # get just the date..
            my @t = split(':');
            $CubScoutYTD = "Year To Date ($t[1]) Reported Advancements<br>for Cub Scout Packs";
        }
    }
    close DataFile;
}

sub HTMLheadder {
    $HTMLheadder = <<"END";
<!DOCTYPE html>
<html>
<head>
  <!meta http-equiv=refresh content=3;>
  <link rel="stylesheet" href="/ChiefOkemosDistrict/Advancement/coda.css">
  <title></title>
  <style>
    table { overflow: hidden; }
    table, th, td { border-collapse: collapse; border: 1px solid black; text-align: center; white-space: nowrap; position: relative; }
    th, td { padding-left: 4px; padding-right: 4px; }
    center { font-weight: bold; }
    caption { font-weight: bold; }
    tr:first-child { background-color: lightgrey; }
    td:hover::before, td:hover::after  { background-color: lightgreen; content: ""; position: absolute; }
    /*Row*/
    td:hover::before { height: 100%;    left: -5000px; top: 0;      width: 10000px; z-index: -2; }
    /*Column*/
    td:hover::after  { height: 10000px; left: 0;       top: -5000px; width: 100%;   z-index: -1; }
  </style>
</head>
<body>
  <script language="JavaScript" type="text/javascript" src="/ChiefOkemosDistrict/Advancement/menu.js"></script>
END
    print myHTMLoutput $HTMLheadder;
}

sub HTMLfooter {
    $HTMLfooter = <<"END";
  <script language="JavaScript" type="text/javascript" src="/ChiefOkemosDistrict/Advancement/footer.js"></script>
</body>
</html>
END
    print myHTMLoutput $HTMLfooter;
}


# sub dts { #Sec=$T[0],M=1,H=2, mDay=3,Mon=4,Yr=5, wDay=6,yDay=7, isDST=8
# my (@T)=localtime; ++$T[4]; $T[5]+=1900;
# $dtsName = qq[$T[5]/$T[4]/$T[3]-$T[2]:$T[1]:$T[0]];
# }
