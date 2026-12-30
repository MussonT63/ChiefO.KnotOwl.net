<!-- hide script from old browsers

let tableR = document.getElementById('CommitteeRight');
let rowR, cellR;
for ( let i = 0; i < YTD.length; i++ ) { // for each value in the data file
	if ( i == 0 ) {			 // first json data element = date for "YTD"
		let th=document.createElement('th');
		th.innerHTML = YTD[i];
		tableR.children[0].children[i].insertBefore(th, null);
	} else { // All the json data elements
		rowR = tableR.children[0].children[i];
		cellR = document.createElement('th');
		cellR.innerHTML = YTD[i];
		rowR.appendChild(cellR);
		rowR.insertBefore(cellR, null);
	}
}

// end hiding script from old browsers -->
