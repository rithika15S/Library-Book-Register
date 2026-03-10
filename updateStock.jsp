<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<title>Book Issue Result</title>
<meta charset="UTF-8">

<style>
body{
    font-family: 'Times New Roman', Times, serif;
    background: linear-gradient(120deg, #38BDF8, #6D28D9, #1E3A8A);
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
.container{
    width:500px;
    margin:60px auto;
    background:white;
    padding:25px;
    border-radius:8px;
    box-shadow:0px 0px 12px #ccc;
    text-align:center;
}
.success{
    color:green;
    font-weight:bold;
    margin:10px 0;
}
.error{
    color:red;
    font-weight:bold;
    margin:10px 0;
}
.slot{
    background:#e8f5e9;
    padding:15px;
    border-radius:6px;
    margin-top:20px;
    font-size:20px;
    font-weight:bold;
    color:#2e7d32;
}
button{
    margin-top:20px;
    padding:10px 20px;
    background:purple;
    color:white;
    border:none;
    border-radius:5px;
    cursor:pointer;
}
button:hover{
    background:palevioletred;
}
</style>
</head>

<body>

<h1> CTTE WOMEN COLLEAGE - MARYLAND LIBRARY</h1>

<div class="container">


<h2>📚 Book Issue Result</h2>

<%
String studentId = request.getParameter("studentId");
String studentName = request.getParameter("studentName");
String dept = request.getParameter("department");
String year = request.getParameter("year");
String hod = request.getParameter("hodName");
String[] books = request.getParameterValues("books");

Connection con = null;

try{

Class.forName("com.mysql.cj.jdbc.Driver");

con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/library_db",
"root",
"Rithika@312110333"
);

PreparedStatement check = con.prepareStatement(
"SELECT roll_no FROM student_registration WHERE roll_no=?");

check.setString(1, studentId);

ResultSet rsCheck = check.executeQuery();

if(rsCheck.next()){

out.println("<div class='error'>⚠ This Roll Number Already Registered!</div>");
out.println("<p>already books issued for this roll number .</p>");

return;
}

// 🎫 SLOT NUMBER GENERATE
int slotNo = 1;

PreparedStatement getSlot = con.prepareStatement(
"SELECT MAX(slot_no) FROM book_issue");

ResultSet rsSlot = getSlot.executeQuery();

if(rsSlot.next()){
    slotNo = rsSlot.getInt(1) + 1;
}


// --- STOCK UPDATE + ISSUE SAVE ---
int i=0;
String b1="", b2="", b3="";

for(String book : books){

PreparedStatement ps = con.prepareStatement(
"SELECT stock FROM book_stock WHERE book_name=? AND department=?");

ps.setString(1, book);
ps.setString(2, dept);

ResultSet rs = ps.executeQuery();

if(rs.next()){

int stock = rs.getInt("stock");

if(stock > 0){

// Reduce stock
PreparedStatement update = con.prepareStatement(
"UPDATE book_stock SET stock = stock - 1 WHERE book_name=? AND department=?");

update.setString(1, book);
update.setString(2, dept);
update.executeUpdate();


// 🔹 INSERT INTO ISSUE TABLE WITH SLOT
PreparedStatement issue = con.prepareStatement(
"INSERT INTO book_issue (student_id, student_name, department, year, hod_name, book_name, slot_no) VALUES (?,?,?,?,?,?,?)"
);

issue.setString(1, studentId);
issue.setString(2, studentName);
issue.setString(3, dept);
issue.setString(4, year);
issue.setString(5, hod);
issue.setString(6, book);
issue.setInt(7, slotNo);
issue.executeUpdate();


out.println("<div class='success'>"+book+" - Successfully Issued ✔</div>");

if(i==0) b1=book;
else if(i==1) b2=book;
else if(i==2) b3=book;

i++;

}else{
out.println("<div class='error'>"+book+" - Out of Stock ✖</div>");
}

}else{
out.println("<div class='error'>"+book+" - Not Found ✖</div>");
}

}

// --- STUDENT SAVE ---
PreparedStatement save = con.prepareStatement(
"INSERT INTO student_registration (roll_no,student_name,department,year,hod_name,book1,book2,book3) VALUES (?,?,?,?,?,?,?,?)"
);

save.setString(1, studentId);
save.setString(2, studentName);
save.setString(3, dept);
save.setString(4, year);
save.setString(5, hod);
save.setString(6, b1);
save.setString(7, b2);
save.setString(8, b3);

save.executeUpdate();

out.println("<h3>Collect the Books From the Librarian 👍</h3>");

// 🎫 SLOT SHOW
out.println("<div class='slot'>🎟 Your Slot Number : "+slotNo+"</div>");
out.println("<p>Show this slot number in library to collect your books.</p>");

}catch(Exception e){
out.println("<div class='error'>Error : "+e.getMessage()+"</div>");
}
%>

<br>

<form action="studentRegister.jsp">

</form>

</div>

</body>
</html>