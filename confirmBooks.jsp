<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<title>Confirm Books</title>
<meta charset="UTF-8">

<style>
body{
    font-family: 'Times New Roman', Times, serif;
     background: linear-gradient(120deg, #38BDF8, #6D28D9, #1E3A8A);
    backdrop-filter: blur(10px);
}

.container{
    width: 450px;
    margin: 60px auto;
    background: white;
    padding: 25px;
    border-radius: 8px;
    box-shadow: 0px 0px 12px #ccc;
    text-align:center;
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
    color:#333;
}

.book{
    background:#eaf4ff;
    margin:10px 0;
    padding:10px;
    border-radius:5px;
    font-weight:bold;
}

button{
    margin-top:20px;
    padding:10px 20px;
    border:none;
    background:purple;
    color:white;
    border-radius:5px;
    cursor:pointer;
    font-size:15px;
}

button:hover{
    background:palevioletred;
}
</style>

</head>

<body>
<h1> CTTE WOMEN COLLEAGE - MARYLAND LIBRARY</h1>

<div class="container">

<h2>Confirm Selected Books</h2>

<%
String studentId = request.getParameter("studentId");
String studentName = request.getParameter("studentName");
String dept = request.getParameter("department");
String year = request.getParameter("year");
String hod = request.getParameter("hodName");
String[] books = request.getParameterValues("books");

if(books == null){
    out.println("<h3>Please select at least one book</h3>");
    return;
}

// Commerce Mapping
if(dept.equals("BCom") || dept.equals("BBA") || dept.equals("MCOM")){
    dept = "COMMERCE";
}
%>

<form action="updateStock.jsp" method="post">

<input type="hidden" name="studentId" value="<%=studentId%>">
<input type="hidden" name="studentName" value="<%=studentName%>">
<input type="hidden" name="department" value="<%=dept%>">
<input type="hidden" name="year" value="<%=year%>">
<input type="hidden" name="hodName" value="<%=hod%>">

<h3>Books Ready to Issue 📚</h3>

<%
for(String book : books){
%>
    <div class="book">
        <%=book%> - Ready to Confirm ✅
    </div>
    <input type="hidden" name="books" value="<%=book%>">
<%
}
%>

<button type="submit">Confirm & Issue Books</button>

</form>

</div>

</body>
</html>