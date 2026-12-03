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
        # ..District,Organization,Unit_ID,Discovery_Award_MTD,Discovery_Award_YTD,Pathfinder_Award_MTD,Pathfinder_Award_YTD,Summit_Award_MTD,Summit_Award_YTD,Venturing_Award_MTD,Venturing_Award_YTD,Total_MTD,Total_YTD,Current_Total_Youth_Membership
        next LINE if /:/; next LINE if /^\.\.$/; next LINE if /This/;
        next LINE if /Troop/;
        s/"//g; # strip out double quotes
	# s/_Award_YTD//g; s/_YTD//g; # strip "_YTD"
	# s/_Award_PTD//g; s/_PTD//g; # strip "_PTD" for year end when we do all of last year for a month or 2
        s/organizationname/Unit/g;
        s/venturingawardytd/Venturing/g; s/venturingdiscoveryawardytd/Discovery/g;
        s/venturingpathfinderawardytd/Pathfinder/g; s/venturingsummitawardytd/Summit/g;
        s/totalytd/Total/g; s/youthqtt/Youth/g;
        my @t = split(',');
        next LINE if $t[1] =~ /Chief Okemos 20/;
        $t[1] =~ s/"//g; # Strip quotes from unit name
        $t[13] =~ s/Current_Total_//; # a little wording edit to truncate Youth_Membership
        print myHTMLoutput "    <tr><td>$t[1]\t<td>$t[10]\t<td>$t[4]\t<td>$t[6]\t<td>$t[8]\t<td>$t[12]<td>$t[13]\n";
    }
    print myHTMLoutput "  </table><br>";
}

sub ProcessTroops {
    print myHTMLoutput "<table> <tr> <th colspan=12 bgcolor=#fff> $ScoutsBSAYTD </th> </tr> </table>\n<table>\n";
    open (DataFile, "DetailedAdvancementReportScoutsBSA_Data.csv");
    LINE: while (<DataFile>) { chomp;
        # ..District,Organization,Unit_ID,Scout_MTD,Scout_YTD,Tenderfoot_MTD,Tenderfoot_YTD,Second_Class_MTD,Second_Class_YTD,First_Class_MTD,First_Class_YTD,Star_MTD,Star_YTD,Life_MTD,Life_YTD,Eagle_MTD,Eagle_YTD,Total_MTD,Total_YTD,Palms_MTD,Palms_YTD,Merit_Badges_MTD,Merit_Badges_YTD,Current_Total_Youth_Membership
        # ..distorgname,organizationname,unitid,scoutmtd,scoutytd,tenderfootmtd,tenderfootytd,secondclassmtd,secondclassytd,firstclassmtd,firstclassytd,starmtd,starytd,lifemtd,lifeytd,eaglemtd,eagleytd,totalmtd,totalytd,palmsmtd,palmsytd,meritbadgesmtd,meritbadgesytd,youthqtt
        next LINE if /:/; next LINE if /^\.\.$/; next LINE if /This/;
        next LINE if /Pack/; next LINE if /Crew/;
        s/ytd//g; # strip "_YTD"
        s/organizationname/Unit/g;
        s/scout/Scout/g; s/tenderfoot/Tenderfoot/g; s/secondclass/Second Class/g; s/firstclass/First Class/g;
        s/star/Star/g; s/life/Life/g; s/eagle/Eagle/g;
        s/total/Total/g;
        s/palms/Palms/g; s/meritbadges/Merit Badges/g;
        s/youthqtt/Youth/g;
        # s/_PTD//g; # strip "_PTD" for year end when we do all of last year for a month or 2
        s/"//g; # strip out double quotes
        my @t = split(',');
        next LINE if $t[1] =~ /Chief Okemos 20/;
        $t[1] =~ s/"//g; # Strip quotes from unit name
        $t[23] =~ s/Current_Total_//; # a little wording edit to truncate Youth_Membership
        print myHTMLoutput "    <tr><td>$t[1]\t<td>$t[4]\t<td>$t[6]\t<td>$t[8]\t<td>$t[10]\t<td>$t[12]\t<td>$t[14]\t<td>$t[16]\t<td>$t[18]\t<td>$t[20]\t<td>$t[22]\t<td>$t[23]\n";
    }
    print myHTMLoutput "  </table><br>";
}

sub ProcessPacks {
    print myHTMLoutput "<table> <tr> <th colspan=12 bgcolor=#fff> $CubScoutYTD </th> </tr> </table>\n<table>\n";
    open (DataFile, "DetailedAdvancementReportCubScout_Data.csv");
    LINE: while (<DataFile>) { chomp;
        # ..District,Organization,Unit_ID,Lion_MTD,Lion_YTD,Tiger_MTD,Tiger_YTD,Bobcat_MTD,Bobcat_YTD,Wolf_MTD,Wolf_YTD,Bear_MTD,Bear_YTD,Webelos_MTD,Webelos_YTD,Arrow_of_Light_MTD,Arrow_of_Light_YTD,Ranks_MTD,Ranks_YTD,Current_Total_Youth_Membership
        next LINE if /:/; next LINE if /^\.\.$/; next LINE if /This/;
        next LINE if /Troop/;
        s/"//g; s/ytd//g; # strip string
        s/organizationname/Unit/g;
        s/lion/Lion/g; s/tiger/Tiger/g; s/bobcat/Bobcat/g; s/wolf/Wolf/g;
        s/bear/Bear/g; s/webelos/Webelos/g; s/light/AoL/g;
        s/ranks/Ranks/g; s/youthqtt/Youth/g;
        my @t = split(',');
        next LINE if $t[1] =~ /Chief Okemos 20/;
        $t[1] =~ s/"//g; # Strip quotes from unit name
        $t[19] =~ s/Current_Total_//; # a little wording edit to truncate Youth_Membership
        print myHTMLoutput "    <tr><td>$t[1]\t<td>$t[4]\t<td>$t[6]\t<td>$t[8]\t<td>$t[10]\t<td>$t[12]\t<td>$t[14]\t<td>$t[16]\t<td>$t[18]\t<td>$t[19]\n";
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
