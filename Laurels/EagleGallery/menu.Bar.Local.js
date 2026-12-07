// define the links
let linkEagle = document.createElement('a');  // 1. Create the <a> element // <a href="/Laurels/EagleGallery">Eagle Gallery</a> |
    linkEagle.href = '/Laurels/EagleGallery'; // 2. Set the URL and visible text
    linkEagle.textContent = 'Eagle Gallery';  // link text
    document.body.appendChild(linkEagle);
let linkDAMSB = document.createElement('a');
    linkDAMSB.href = '/Laurels/DAM-SB';
    linkDAMSB.textContent = 'District Award of Merit & Silver Beaver';
    document.body.appendChild(linkDAMSB);
let linkDA = document.createElement('a');
    linkDA.href = '/Laurels/DistrictAwards';
    linkDA.textContent = 'District Awards';
    document.body.appendChild(linkDA);

// wrap the links in a centered 'p' element
let p = document.createElement("p");              // 1. Create the <p> element
    p.setAttribute("style","text-align:center;font-size:20px;"); // center the p stuff
    p.append(linkEagle, ' || ', linkDAMSB, ' || ', linkDA);
    document.body.appendChild(p);                 // 2. Add it to the page (e.g., at the end of the <body>)

// link.target = '_blank';                   // Optional: Open link in a new tab safely
// link.rel = 'noopener noreferrer';
