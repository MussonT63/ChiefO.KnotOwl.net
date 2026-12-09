// define the links
let linkSummary = document.createElement('a');
    linkSummary.href = 'DetailedAdvancementReport_Summary.html';
    linkSummary.textContent = 'Summary';
    document.body.appendChild(linkSummary);

let linkDetail = document.createElement('a');
    linkDetail.href = 'DetailedAdvancementReport.html';
    linkDetail.textContent = 'Detail';
    document.body.appendChild(linkDetail);

let linkHistory = document.createElement('a');
    linkHistory.href = 'DetailedAdvancementReport_SummaryHistory.html';
    linkHistory.textContent = 'History';
    document.body.appendChild(linkHistory);

let linkCommittee = document.createElement('a'); // 1. Create the <a> element
    linkCommittee.href = 'DetailedAdvancementReport_DistrictCommittee.html'; // 2. Set the URL
    linkCommittee.textContent = 'District Committee'; // link text
    document.body.appendChild(linkCommittee);

// wrap the links in a centered 'p' element
let p = document.createElement("p");                             // Create the <p> element
    p.setAttribute("style","text-align:center;font-size:20px;"); // Style the <p>
    p.append(linkSummary, ' || ', linkDetail, ' || ', linkHistory, ' || ', linkCommittee);                // What goes in the <p>
    document.body.appendChild(p);                                // Add it to the page

// link.target = '_blank';                   // Optional: Open link in a new tab safely
// link.rel = 'noopener noreferrer';
