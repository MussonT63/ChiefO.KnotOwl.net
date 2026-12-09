<!-- hide script from old browsers

let tableL = document.getElementById('CommitteeLeft');
let rowL, cellL;
for ( let i = 0; i < YTD.length; i++ ) { // for each value in the data file
	if ( i == 0 ) {			 // first json data element = date for "YTD"
		let th=document.createElement('th');
		th.innerHTML = YTD[i];
		tableL.children[0].children[i].insertBefore(th, tableL.children[0].children[i].children[0]);
	} else { // All the json data elements
		rowL = tableL.children[0].children[i];
		cellL = document.createElement('th');
		cellL.innerHTML = YTD[i];
		rowL.appendChild(cellL);
		rowL.insertBefore(cellL, rowL.children[0]);
	}
}

// end hiding script from old browsers -->
