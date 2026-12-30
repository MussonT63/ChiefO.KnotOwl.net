 /*
// new way with centered table
let tableUC = document.createElement("table"); // Create the element
    tableUC.setAttribute("style","width: 300px; margin-left: auto; margin-right: auto; border-collapse: collapse; border: 2px solid red; white-space: nowrap; "); // Style it
    document.body.appendChild(tableUC);        // Add it to the page

let trUC = document.createElement("tr");
    //document.body.appendChild(trUC);           // Add it to the page
    tableUC.appendChild(trUC);                   // Make tr a child of table

let tdUC = document.createElement("td");       // Create the element
    tdUC.setAttribute("style"," text-align: center; color: red; font-size: 200%; padding: 0px 9px; "); // Style it
    tdUC.append('Under Construction');         // Include the text
    //document.body.appendChild(tdUC);           // Add it to the page
    trUC.appendChild(tdUC);                      // make td a child of tr

let img1UC = document.createElement("img");    // Create the element
    img1UC.setAttribute("src","/img/traffic-barrier-svgrepo-com.svg");
    img1UC.setAttribute("style","width: 25px; "); // Style it
    //document.body.appendChild(img1UC);           // Add it to the page
let img3UC = document.createElement("img");    // Create the element
    img3UC.setAttribute("src","/img/traffic-barrier-svgrepo-com.svg");
    img3UC.setAttribute("style","width: 25px; "); // Style it
    //document.body.appendChild(img3UC);           // Add it to the page

    tdUC.prepend(img1UC);      // How to use the same image instead of duplicating code
    tdUC.appendChild(img3UC);  // How to use the same image instead of duplicating code

let progressUCp = document.createElement("progress"); // <progress  style="width: 50%;"></progress>
    progressUCp.setAttribute("style","width: 100%; height: 9px; display: block; ");
    progressUCp.setAttribute("value","90");
    progressUCp.setAttribute("max","100");
    tdUC.appendChild(progressUCp);  // How to use the same image instead of duplicating code
 */






 /* ======================================================================== */

/* // would like to put this cylon above the words.. // would like to put this cylon above the words..
let progressUC = document.createElement("progress"); // <progress  style="width: 50%;"></progress>
    progressUC.setAttribute("style","width: 100%; height: 9px; display: block; ");
    tdUC.appendChild(progressUC);  // How to use the same image instead of duplicating code
 */

/* // html in js new way
document.write('  <table style="margin-left: auto; margin-right: auto; border-collapse: collapse; border: 2px solid red; white-space: nowrap;" > ')
document.write('    <tr> ')
document.write('      <td style="text-align: center; color: red; font-size: 200%; padding: 0px 9px;">Under Construction</td> ')
document.write('    </tr> ')
document.write('  </table> ')
*/

/* // old way with hr-p-hr
let hrUnderConstruction1 = document.createElement("hr"); // Create the element
    hrUnderConstruction1.setAttribute("style","border:none;height:2px;background-color:red;"); // Style it
    document.body.appendChild(hrUnderConstruction1);     // Add it to the page

let pUnderConstruction = document.createElement("p"); // Create the element
    pUnderConstruction.setAttribute("style","text-align:center;color:red;font-size:200%;"); // Style it
    pUnderConstruction.append('Under Construction');  // Include the text
    document.body.appendChild(pUnderConstruction);    // Add it to the page

let hrUnderConstruction2 = document.createElement("hr"); // Create the element
    hrUnderConstruction2.setAttribute("style","border:none;height:2px;background-color:red;"); // Style it
    document.body.appendChild(hrUnderConstruction2);     // Add it to the page
 */

