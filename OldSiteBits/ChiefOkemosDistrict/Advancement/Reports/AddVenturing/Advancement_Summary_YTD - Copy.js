<!-- hide script from old browsers

let table = document.getElementById('AdvSum');
let row, cell;
for (let i = 0; i < YTD.length; i++) { // for each value in the data file
	if (i == 0) {						// first row, date from json
		let th=document.createElement('th');
		th.innerHTML = YTD[i];
		table.children[0].children[i].insertBefore(th, table.children[0].children[i].children[0]);
	} else if (i == 1 || i == 11 || i == 23) {		// "YTD" rows are TH!
		th=document.createElement('th');
		th.innerHTML = YTD[i];
		table.children[0].children[i].insertBefore(th, table.children[0].children[i].children[0]);
	} else if (i >= 2 && i <= 9) {					// all the cub rows
		row = table.children[0].children[i];
		cell = document.createElement('td');
		cell.innerHTML = YTD[i];
		row.appendChild(cell);
		row.insertBefore(cell, row.children[0]);
	} else if (i == 10 || i == 22) {			// A blank row to separate sections
	// } else if (i == 11) {				// Scouts BSA "YTD" row
		// th=document.createElement('th');
		// th.innerHTML = YTD[i];
		// table.children[0].children[i].insertBefore(th, table.children[0].children[i].children[0]);
	} else if (i < 21 ) {					// 
		row = table.children[0].children[i];
		cell = document.createElement('td');
		cell.innerHTML = YTD[i];
		row.appendChild(cell);
		row.insertBefore(cell, row.children[0]);
	// } else if (i == 22) {					// this makes the row not have a blank cell
	// } else if (i == 23) {				// Venturing row "YTD"
		// th=document.createElement('th');
		// th.innerHTML = YTD[i];
		// table.children[0].children[i].insertBefore(th, table.children[0].children[i].children[0]);
	} else if (i > 23) {					// all the rest of the data
	//} else { // all the rest of the data
		row = table.children[0].children[i];
		cell = document.createElement('td');
		cell.innerHTML = YTD[i];
		row.appendChild(cell);
		row.insertBefore(cell, row.children[0]);
	}
}
//
// end hiding script from old browsers -->
