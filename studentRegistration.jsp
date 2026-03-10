<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Library Book Registration</title>

<style>
body {
    font-family: 'Times New Roman', Times, serif;
    background: linear-gradient(120deg, #38BDF8, #6D28D9, #1E3A8A);
    backdrop-filter: blur(10px);
        background-size: cover;
    background-repeat: no-repeat;
    background-position: center;
    height: 100vh;
}

main{

    backdrop-filter: blur(10px);
}
h1{

 width:70%;
  margin: 50px auto;
   padding: 10px;
    background-color: palevioletred;
    text-align: center;
   border: 2px solid black;
        border-radius: 10px;
        margin-bottom: 10px;
         margin-top: 10px;
}
.container {
    width: 450px;
    margin: 50px auto;
    padding: 20px;
    background: white;
    border-radius: 8px;
    box-shadow: 0px 0px 10px #ccc;
}

h2 {
    text-align: center;
    font-size: xx-large;
}

label {
    display: block;
    margin-top: 10px;
}

input, select {
    width: 100%;
    padding: 6px;
    margin-top: 5px;
}

button {
    margin-top: 15px;
    padding: 8px;
    width: 100%;
    background-color:purple;
    color: white;
    border: none;
    border-radius: 4px;
    cursor: pointer;
}

button:hover {
    background-color: palevioletred;
}

#bookList {
    margin-top: 15px;
}
</style>
</head>

<body>
<main></main>
<h1> CTTE WOMEN COLLEAGE - MARYLAND LIBRARY</h1>
<div class="container">
<h2>Library Book Registration</h2>

<form action="confirmBooks.jsp" method="post" onsubmit="return validateRoll()">

<label>Roll Number:</label>
<input type="text" id="studentId" name="studentId" required>

<label>Student Name:</label>
<input type="text" name="studentName" required>

<label>Department:</label>
<select id="department" name="department" onchange="showBooks()" required>
<option value="">--Select Department--</option>
<option value="BCom">B.Com</option>
<option value="BBA">BBA</option>
<option value="MCOM">M.Com</option>
<option value="BCA">BCA</option>
<option value="BSc">B.Sc CS</option>
<option value="MBA">MBA</option>
<option value="MCA">MCA</option>
</select>

<label>Year of Study:</label>
<select name="year" required>
<option value="">--Select Year--</option>
<option value="1">1st Year</option>
<option value="2">2nd Year</option>
<option value="3">3rd Year</option>
<option value="PG1">PG - 1st Year</option>
<option value="PG2">PG - 2nd Year</option>
</select>

<label>HOD Name:</label>
<select name="hodName" required>
<option value="">--Select HOD--</option>
<option value="Dr. Ramesh">Dr. Ramesh</option>
<option value="Dr. Kavitha">Dr. Kavitha</option>
<option value="Dr. Suresh">Dr. Suresh</option>
<option value="Dr. Priya">Dr. Priya</option>
<option value="Dr. Anitha">Dr. Anitha</option>
</select>

<div id="bookList"></div>

<button type="submit">Register Request Books</button>

</form>
</div>

<script>

// Roll number must be 6 digits
function validateRoll(){
    let roll = document.getElementById("studentId").value;
    let pattern = /^[0-9]{6}$/;

    if(!pattern.test(roll)){
        alert("Roll Number must be exactly 6 digits");
        return false;
    }
    return true;
}

// Show books based on department
function showBooks() {

let dept = document.getElementById("department").value;
let bookList = document.getElementById("bookList");
let books = "";

// COMMERCE GROUP
if(dept === "BCom" || dept === "BBA" || dept === "MCOM") {
books = `
<h3>Select Maximum 3 Books</h3>
<input type="checkbox" name="books" value="Income Tax" onclick="limitSelection(this)"> Income Tax<br>
<input type="checkbox" name="books" value="Corporate Accounting" onclick="limitSelection(this)"> Corporate Accounting<br>
<input type="checkbox" name="books" value="Marketing" onclick="limitSelection(this)"> Marketing<br>
<input type="checkbox" name="books" value="Financial Management" onclick="limitSelection(this)"> Financial Management<br>
<input type="checkbox" name="books" value="Business Law" onclick="limitSelection(this)"> Business Law<br>
`;
}

// BCA
else if(dept === "BCA") {
books = `
<h3>Select Maximum 3 Books</h3>
<input type="checkbox" name="books" value="Java" onclick="limitSelection(this)"> Java<br>
<input type="checkbox" name="books" value="DBMS" onclick="limitSelection(this)"> DBMS<br>
<input type="checkbox" name="books" value="Data Structures" onclick="limitSelection(this)"> Data Structures<br>
<input type="checkbox" name="books" value="Operating System" onclick="limitSelection(this)"> Operating System<br>
<input type="checkbox" name="books" value="Web Technology" onclick="limitSelection(this)"> Web Technology<br>
`;
}

// BSc CS
else if(dept === "BSc") {
books = `
<h3>Select Maximum 3 Books</h3>
<input type="checkbox" name="books" value="Python" onclick="limitSelection(this)"> Python<br>
<input type="checkbox" name="books" value="Computer Networks" onclick="limitSelection(this)"> Computer Networks<br>
<input type="checkbox" name="books" value="Software Engineering" onclick="limitSelection(this)"> Software Engineering<br>
<input type="checkbox" name="books" value="Artificial Intelligence" onclick="limitSelection(this)"> Artificial Intelligence<br>
<input type="checkbox" name="books" value="Cloud Computing" onclick="limitSelection(this)"> Cloud Computing<br>
`;
}

// MBA
else if(dept === "MBA") {
books = `
<h3>Select Maximum 3 Books</h3>
<input type="checkbox" name="books" value="HRM" onclick="limitSelection(this)"> HRM<br>
<input type="checkbox" name="books" value="Marketing Management" onclick="limitSelection(this)"> Marketing Management<br>
<input type="checkbox" name="books" value="Finance Management" onclick="limitSelection(this)"> Finance Management<br>
<input type="checkbox" name="books" value="Operations" onclick="limitSelection(this)"> Operations<br>
<input type="checkbox" name="books" value="Business Analytics" onclick="limitSelection(this)"> Business Analytics<br>
`;
}

// MCA
else if(dept === "MCA") {
books = `
<h3>Select Maximum 3 Books</h3>
<input type="checkbox" name="books" value="Advanced Java" onclick="limitSelection(this)"> Advanced Java<br>
<input type="checkbox" name="books" value="Machine Learning" onclick="limitSelection(this)"> Machine Learning<br>
<input type="checkbox" name="books" value="Data Mining" onclick="limitSelection(this)"> Data Mining<br>
<input type="checkbox" name="books" value="Big Data" onclick="limitSelection(this)"> Big Data<br>
<input type="checkbox" name="books" value="Cyber Security" onclick="limitSelection(this)"> Cyber Security<br>
`;
}

bookList.innerHTML = books;
}

// Max 3 books
function limitSelection(element) {
let checked = document.querySelectorAll('input[name="books"]:checked');
if(checked.length > 3) {
alert("You can select maximum 3 books only!");
element.checked = false;
}
}

</script>
</main>
</body>
</html>