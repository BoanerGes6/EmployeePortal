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
		console.log(salary);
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

function searchEmp(){
	const searchBy = document.getElementById('searchFeild');
	
	console.log(searchBy.value);
	searchBy.value = '';
}