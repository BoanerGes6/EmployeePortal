window.addEventListener("DOMContentLoaded", () => {
	fetch("/data/allEmployee")
	.then(response => response.json())
	.then(data => {
		console.log(data);
		tableRender(data);
	})
	.catch(error => alert(error.message));
})

const tableBody = document.getElementById('deactivateTableBody');

function tableRender(data) {
	tableBody.innerHTML = '';
	data.forEach(employee => {
		const row = document.createElement("tr");
		const joinDate = employee.date+'/'+employee.month+'/'+employee.year;
		const salary = parseFloat(employee.basicSalary) + parseFloat(employee.medicalExpence);

		row.innerHTML = `
			<td>${employee.employeeID}</td>
			<td>${employee.name}</td>
			<td>${employee.department}</td>
			<td>${joinDate}</td>
			<td>${salary}</td>
			<td>${'active'}</td>
		`;
		tableBody.appendChild(row);
	});
}

document.getElementById('search').addEventListener('submit', function(event) {
	event.preventDefault();
	
	const searchFeild = document.getElementById('searchFeild');
	const query = searchFeild.value.trim();
	
	if (query === "") return;
	
	fetch(`/data/searchBy?query=${encodeURIComponent(query)}`)
	.then(response => response.json())
	.then(data => {
		console.log("data => ",data);
		
		if (data.length === 0) {
			tableBody.innerHTML = `<tr><td colspan="6" style="text-align:center;">No employee found</td></tr>`;
		} else {
			tableRender(data);
		}
		
		searchFeild.value='';
	})
	.catch(error => alert(error.message))
})