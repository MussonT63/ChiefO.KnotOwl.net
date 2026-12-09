<!-- hide script from old browsers

let table = document.getElementById('CommitteeRight');
let row, cell;
for ( let i = 0; i < YTD.length; i++ ) { // for each value in the data file
	if ( i == 0 ) {			 // first json data element = date for "YTD"
		let th=document.createElement('th');
		th.innerHTML = YTD[i];
		table.children[0].children[i].insertBefore(th, null);
	} else { // All the json data elements
		row = table.children[0].children[i];
		cell = document.createElement('th');
		cell.innerHTML = YTD[i];
		row.appendChild(cell);
		row.insertBefore(cell, null);
	}
}

// end hiding script from old browsers -->
