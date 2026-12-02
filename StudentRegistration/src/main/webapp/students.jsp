<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %><%@ page import="java.util.List,com.day3.registration.Student" %>
<% List<Student> students=(List<Student>)session.getAttribute("students"); %>
<!DOCTYPE html><html><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Registered Students</title><link rel="stylesheet" href="css/style.css"></head><body><main class="wrap">
<header><h1>Registered Students</h1><p>Registrations in the current browser session</p></header><section class="card"><div class="actions"><a class="btn" href="index.jsp">+ Register Student</a></div>
<% if(students==null||students.isEmpty()){ %><p>No students registered yet.</p><% }else{ %><div class="tablebox"><table><tr><th>Roll Number</th><th>Name</th><th>Email</th><th>Course</th><th>Phone</th></tr>
<% for(Student s:students){ %><tr><td><%=s.getRollNumber()%></td><td><%=s.getName()%></td><td><%=s.getEmail()%></td><td><%=s.getCourse()%></td><td><%=s.getPhone()%></td></tr><% } %></table></div><% } %></section><footer>Demo data is stored in the HTTP session.</footer></main></body></html>
