<!-- hide script from old browsers
  let tableMBC = document.getElementById('MBCtable');
  let rowMBC, cellMBC;

  for (let i = 0; i < MBCs.length; i++) { // for each data line
    rowMBC = document.createElement('tr'); // create a row

    // create a fn cell and add it to the row
    cellMBC = document.createElement('td');
    cellMBC.innerHTML = MBCs[i][0];
    rowMBC.appendChild(cellMBC);

    // create a ln cell and add it to the row
    cellMBC = document.createElement('td');
    cellMBC.innerHTML = MBCs[i][1];
    rowMBC.appendChild(cellMBC);

    // create a MBCs cell and add it to the row
    cellMBC = document.createElement('td');
    let content = "";
      // grab all the rest and put it into "content" to put in the cell
      for (let j = 2; j < MBCs[i].length; j++) {
        content = content.concat(" ", MBCs[i][j]);
      }
    cellMBC.innerHTML = content;
    rowMBC.appendChild(cellMBC);

    // add the row to the table
    tableMBC.appendChild(rowMBC);
  }
// end hiding script from old browsers -->
