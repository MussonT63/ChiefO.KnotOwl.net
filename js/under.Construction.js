// new way with centered table
let table = document.createElement("table"); // Create the element
    table.setAttribute("style","width: 300px; margin-left: auto; margin-right: auto; border-collapse: collapse; border: 2px solid red; white-space: nowrap; "); // Style it
    document.body.appendChild(table);        // Add it to the page

let tr = document.createElement("tr");
    document.body.appendChild(tr);           // Add it to the page
    table.appendChild(tr);                   // Make tr a child of table

let td = document.createElement("td");       // Create the element
    td.setAttribute("style"," text-align: center; color: red; font-size: 200%; padding: 0px 9px; "); // Style it
    td.append('Under Construction');         // Include the text
    document.body.appendChild(td);           // Add it to the page
    tr.appendChild(td);                      // make td a child of tr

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

