document.write( "<hr>" )

let linkChiefO = document.createElement('a');
    linkChiefO.href = 'https://ChiefO.KnotOwl.net';
    linkChiefO.textContent = 'ChiefO.KnotOwl.net';
    document.body.appendChild(linkChiefO);

let yyyy = new Date().getFullYear()

let linkChiefOlocalhost = document.createElement('a');
    linkChiefOlocalhost.href = 'http://localhost:8020';
    linkChiefOlocalhost.textContent = 'localhost:8020';
    document.body.appendChild(linkChiefOlocalhost);

let pSite = document.createElement("p");
    pSite.setAttribute("style","text-align:center;");
    pSite.append(linkChiefO, ' \u00A9', yyyy);

    pSite.append(' (or ', linkChiefOlocalhost, ')');

    document.body.appendChild(pSite);


