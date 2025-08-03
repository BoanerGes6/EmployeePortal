
document.getElementById('submitNewEmployee').addEventListener('submit',function(event) {
	event.preventDefault();
	
	const name = document.getElementById('NewEmpName');
	const employeeID = document.getElementById('EmpId');
	const mobileNumber = document.getElementById('mobileNumber');
	const basicSalary = document.getElementById('basicSalary');
	const medicalExpence = document.getElementById('medicalExpence');
	const department = document.getElementById('department');
	const date = document.getElementById('date');
	const month = document.getElementById('month');
	const year = document.getElementById('year');
	const area = document.getElementById('area');
	const city = document.getElementById('city');
	const district = document.getElementById('district');
	const state = document.getElementById('state');
	const pincode = document.getElementById('pincode');
	
	fetch('/data/newEmployee', {
		method: "POST",
		headers: {
			'content-type': 'application/json'
		},
		body: JSON.stringify({
			name : name.value,
			employeeID : employeeID.value,
			mobileNumber : mobileNumber.value,
			basicSalary : basicSalary.value,
			medicalExpence : medicalExpence.value,
			department : department.value,
			date : date.value,
			month : month.value,
			year : year.value,
			area : area.value,
			city : city.value,
			district : district.value,
			state : state.value,
			pincode : pincode.value
		})
	})
	.then(response => response.json())
	.then(data => {
		console.log(data);
		name.value = '';
		employeeID.value = '';
		mobileNumber.value = '';
		basicSalary.value = '';
		medicalExpence.value = '';
		department.value = 'select';
		date.value = '';
		month.value = '';
		year.value = '';
		area.value = '';
		city.value = '';
		district.value = '';
		state.value = '';
		pincode.value = '';
	})
	.catch(error => alert(error.message));
	
})

function moveToNext(current, nextFieldId) {
	if (current.value.length === parseInt(current.maxLength)) {
		document.getElementById(nextFieldId).focus();
	}
}

