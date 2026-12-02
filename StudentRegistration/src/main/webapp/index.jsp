<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html><html><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Student Registration</title><link rel="stylesheet" href="css/style.css"></head><body><main class="wrap narrow">
<header><h1>Student Registration</h1><p>JSP and Servlet Integration</p></header><section class="card"><h2>Registration Form</h2><p>Enter student details to register.</p>
<% if(request.getAttribute("error")!=null){ %><div class="alert error"><%= request.getAttribute("error") %></div><% } %>
<form action="register" method="post">
<label>Student Name<input name="name" maxlength="80" required></label>
<label>Roll Number<input name="rollNumber" maxlength="30" required></label>
<label>Email Address<input type="email" name="email" required></label>
<label>Course<select name="course" required><option value="">Select course</option><option>B.Tech</option><option>BCA</option><option>B.Sc.</option><option>B.Com</option><option>MCA</option><option>Other</option></select></label>
<label>Phone Number<input type="tel" name="phone" maxlength="15" required></label>
<div class="actions"><button type="submit">Submit Registration</button><a class="btn gray" href="students.jsp">View Registrations</a></div></form></section><footer>Day3Project · JSP · Servlet</footer></main></body></html>
