<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<title>Issued Books Report</title>

<style>
body{
    font-family: Arial;
    background:#f4f6f9;
}
.container{
    width:900px;
    margin:40px auto;
    background:white;
    padding:25px;
    border-radius:8px;
    box-shadow:0px 0px 12px #ccc;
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
h2{
    text-align:center;
}
table{
    width:100%;
    border-collapse:collapse;
    margin-top:20px;
}
th,td{
    border:1px solid #ddd;
    padding:10px;
    text-align:center;
}
th{
    background:#007bff;
    color:white;
}
tr:nth-child(even){
    background:#f2f2f2;
}
</style>
</head>

<body>

<h1> CTTE WOMEN COLLEAGE - MARYLAND LIBRARY</h1>s

<div class="container">
<h2>Issued Books Report</h2>

<table>
<tr>
<th>Roll No</th>
<th>Name</th>
<th>Department</th>
<th>Year</th>
<th>HOD</th>
<th>Book</th>
<th>Issue Date</th>
</tr>

<%
try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/library_db",
"root",
"Rithika@312110333"
);

PreparedStatement ps = con.prepareStatement("SELECT * FROM book_issue");
ResultSet rs = ps.executeQuery();

while(rs.next()){
%>

<tr>
<td><%=rs.getString("student_id")%></td>
<td><%=rs.getString("student_name")%></td>
<td><%=rs.getString("department")%></td>
<td><%=rs.getString("year")%></td>
<td><%=rs.getString("hod_name")%></td>
<td><%=rs.getString("book_name")%></td>
<td><%=rs.getString("issue_date")%></td>
</tr>

<%
}

}catch(Exception e){
out.println("Error : "+e.getMessage());
}
%>

</table>

</div>

</body>
</html>