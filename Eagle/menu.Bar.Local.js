// define the links
let linkCandidate = document.createElement('a');  // 1. Create the <a> element // <a href="Eagle_Process_From_Candidate_Perspective.html"><u>Candidate's</u> perspective</a>
    linkCandidate.href = '/Eagle/Eagle_Process_From_Candidate_Perspective.html'; // 2. Set the URL and visible text
    linkCandidate.textContent = 'Candidate';  // link text
    document.body.appendChild(linkCandidate);
let linkUnit = document.createElement('a');
    linkUnit.href = '/Eagle/Eagle_Process_From_Candidate_Perspective.html?name=unit';
    linkUnit.textContent = 'Unit';
    document.body.appendChild(linkUnit);
let linkContacts = document.createElement('a');
    linkContacts.href = '/Eagle/COD_Contact_Info.html';
    linkContacts.textContent = 'Contacts';
    document.body.appendChild(linkContacts);
let linkTime = document.createElement('a');
    linkTime.href = '/Eagle/Example_Time_Tracking.html';
    linkTime.textContent = 'Time Tracking';
    document.body.appendChild(linkTime);
let linkSBEApp = document.createElement('a');
    linkSBEApp.href = 'How2Download-Eagle_Scout_Rank_Application-Scoutbook.html';
    linkSBEApp.textContent = 'Eagle App';
    document.body.appendChild(linkSBEApp);
let linkLetters = document.createElement('a');
    linkLetters.href = 'https://michiganscouting.org/advancement/#eagle';
    linkLetters.textContent = 'Letters';
    linkLetters.target = '_blank';                   // Optional: Open link in a new tab safely
    document.body.appendChild(linkLetters);
let linkChecklist = document.createElement('a');
    linkChecklist.href = '/Eagle/InboundChecklist.html';
    linkChecklist.textContent = 'Checklist';
    document.body.appendChild(linkChecklist);
let linkLaurels = document.createElement('a');
    linkLaurels.href = '/Laurels/EagleGallery';
    linkLaurels.textContent = 'Laurels';
    document.body.appendChild(linkLaurels);

// wrap the links in a centered 'p' element
let p = document.createElement("p");              // 1. Create the <p> element
    p.setAttribute("style","text-align:center;font-size:20px;"); // center the p stuff
    p.append(linkCandidate, ' || ', linkUnit, ' || ', linkContacts, ' || ', linkTime, ' || ', linkSBEApp, ' || ', linkLetters, ' || ', linkChecklist, ' || ', linkLaurels);
    document.body.appendChild(p);                 // 2. Add it to the page (e.g., at the end of the <body>)

// link.target = '_blank';                   // Optional: Open link in a new tab safely
// link.rel = 'noopener noreferrer';

