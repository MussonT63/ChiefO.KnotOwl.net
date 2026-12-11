// define the links
let linkMBClist = document.createElement('a');
    linkMBClist.href = './';
    linkMBClist.textContent = 'MBC list';
    document.body.appendChild(linkMBClist);
let linkBecomeMBC = document.createElement('a');
    linkBecomeMBC.href = './HowToBecomeMBC.html';
    linkBecomeMBC.textContent = 'Become a MBC';
    document.body.appendChild(linkBecomeMBC);
let linkCheckStatus = document.createElement('a');
    linkCheckStatus.href = './HowToCheckYourMBCStatus.html';
    linkCheckStatus.textContent = 'Check your MBC Status';
    document.body.appendChild(linkCheckStatus);
let linkMBRequirements = document.createElement('a');
    linkMBRequirements.href = 'https://www.scouting.org/meritbadges/';
    linkMBRequirements.textContent = 'MB Requirements';
    linkMBRequirements.target = '_blank';                   // Optional: Open link in a new tab safely
    document.body.appendChild(linkMBRequirements);
let linkScoutbook = document.createElement('a');  // 1. Create the <a> element // <a href="Eagle_Process_From_Candidate_Perspective.html"><u>Candidate's</u> perspective</a>
    linkScoutbook.href = 'https://advancements.scouting.org/roster'; // 2. Set the URL and visible text
    linkScoutbook.textContent = 'Scoutbook';  // link text
    linkScoutbook.target = '_blank';                   // Optional: Open link in a new tab safely
    document.body.appendChild(linkScoutbook);

// wrap the links in a centered 'p' element
let p = document.createElement("p");              // 1. Create the <p> element
    p.setAttribute("style","text-align:center;font-size:20px;"); // center the p stuff
    p.append(linkMBClist, ' || ', linkBecomeMBC, ' || ', linkCheckStatus, ' || ', linkMBRequirements, ' || ', linkScoutbook);
    document.body.appendChild(p);                 // 2. Add it to the page (e.g., at the end of the <body>)

// link.target = '_blank';                   // Optional: Open link in a new tab safely
// link.rel = 'noopener noreferrer';

