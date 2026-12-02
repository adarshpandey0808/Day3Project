<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %><%@ page import="com.day3.marks.model.Student" %>
<% Student s=(Student)request.getAttribute("student");if(s==null){response.sendRedirect("index.jsp");return;} %>
<!DOCTYPE html><html><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Student Result</title><link rel="stylesheet" href="css/style.css"></head><body><main class="wrap narrow">
<header><h1>Student Marks Management</h1><p>Calculated result</p></header><section class="card">
<div class="alert <%= "PASS".equals(s.getResult())?"success":"error" %>">Result: <b><%=s.getResult()%></b></div><h2>Student Result</h2><p><b><%=s.getName()%></b> · Roll Number: <%=s.getRollNumber()%></p>
<table><tr><th>Subject</th><th>Marks</th><th>Maximum</th></tr><tr><td>Java</td><td><%=s.getJavaMarks()%></td><td>100</td></tr><tr><td>DBMS</td><td><%=s.getDbmsMarks()%></td><td>100</td></tr><tr><td>Web Technology</td><td><%=s.getWebMarks()%></td><td>100</td></tr><tr><th>Total</th><th><%=s.getTotal()%></th><th>300</th></tr></table>
<div class="grid" style="margin-top:16px"><div class="tile"><span class="muted">Percentage</span><h2><%=String.format("%.2f",s.getPercentage())%>%</h2></div><div class="tile"><span class="muted">Grade</span><h2><%=s.getGrade()%></h2></div></div>
<div class="actions"><a class="btn" href="index.jsp">Calculate Another Result</a></div></section><footer>Model: Student.java · Controller: MarksServlet.java · View: result.jsp</footer></main></body></html>
