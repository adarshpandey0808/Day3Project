<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %><%@ page import="com.day3.registration.Student" %>
<% Student s=(Student)request.getAttribute("student");if(s==null){response.sendRedirect("index.jsp");return;} %>
<!DOCTYPE html><html><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Registration Complete</title><link rel="stylesheet" href="css/style.css"></head><body><main class="wrap narrow">
<header><h1>Registration Complete</h1><p>Student Registration Application</p></header><section class="card"><div class="alert success">Student registered successfully!</div><h2>Student Details</h2>
<table><tr><th>Name</th><td><%=s.getName()%></td></tr><tr><th>Roll Number</th><td><%=s.getRollNumber()%></td></tr><tr><th>Email</th><td><%=s.getEmail()%></td></tr><tr><th>Course</th><td><%=s.getCourse()%></td></tr><tr><th>Phone</th><td><%=s.getPhone()%></td></tr></table>
<div class="actions"><a class="btn" href="index.jsp">Register Another</a><a class="btn gray" href="students.jsp">View Students</a></div></section></main></body></html>
