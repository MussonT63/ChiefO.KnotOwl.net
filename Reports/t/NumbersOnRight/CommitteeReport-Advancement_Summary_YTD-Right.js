<!-- hide script from old browsers

let table = document.getElementById('CommitteeRight');
let row, cell;
for ( let i = 0; i < YTD.length; i++ ) { // for each value in the data file
	if ( i == 0 ) {			 // first json data element = date for "YTD"
		let th=document.createElement('td');
		th.innerHTML = YTD[i];
		table.children[0].children[i].insertBefore(th, table.children[0].children[i].children[0]);
	} else { // All the json data elements
		row = table.children[0].children[i];
		cell = document.createElement('td');
		cell.innerHTML = YTD[i];
		row.appendChild(cell);
		row.insertBefore(cell, row.children[0]);
	}
}

// end hiding script from old browsers -->
