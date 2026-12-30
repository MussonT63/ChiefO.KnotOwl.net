let brFooter = document.createElement("br"); // Create the element
    document.body.appendChild(brFooter);     // Add it to the page

let hrFooter = document.createElement("hr"); // Create the element
//  hrFooter.setAttribute("style","border:none;height:2px;background-color:red;"); // Style it
    document.body.appendChild(hrFooter);     // Add it to the page

let yyyy = new Date().getFullYear()

let linkChiefO = document.createElement('a');
    linkChiefO.href = 'https://ChiefO.KnotOwl.net';
    linkChiefO.textContent = 'ChiefO.KnotOwl.net';
    document.body.appendChild(linkChiefO);

let pSite = document.createElement("p");
    pSite.setAttribute("style","text-align:center;");
    pSite.append('\u00A9', yyyy, ' ', linkChiefO);
    document.body.appendChild(pSite);

/*
let linkChiefOlocalhost = document.createElement('a');
 // pSite.setAttribute("style","text-align:right;");
    linkChiefOlocalhost.href = 'http://localhost:8020';
    linkChiefOlocalhost.textContent = 'localhost:8020';
    document.body.appendChild(linkChiefOlocalhost);
    pSite.append(' (', linkChiefOlocalhost, ')');
 */
