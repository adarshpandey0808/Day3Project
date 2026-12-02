# Student Marks Management — MVC Architecture
MVC mapping:
- Model: `src/main/java/com/day3/marks/model/Student.java`
- Controller: `src/main/java/com/day3/marks/controller/MarksServlet.java`
- View: `src/main/webapp/index.jsp` and `result.jsp`

Build with `mvn clean package`, deploy `target/StudentMarksMVC.war` to Tomcat 10.1 `webapps`, then open `http://localhost:8080/StudentMarksMVC/`.
The application validates marks, calculates total, percentage, grade and pass/fail status.
