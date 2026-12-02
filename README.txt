DAY3PROJECT — TWO INDEPENDENT JAVA WEB APPLICATIONS

1. StudentRegistration
   Topic: Develop a student registration application using JSP and Servlets.
   Demonstrates JSP form submission, Servlet integration, validation and confirmation.

2. StudentMarksMVC
   Topic: Develop a student marks management application using MVC architecture.
   Demonstrates Model (Student.java), Controller (MarksServlet.java) and Views (JSP pages).

Open each subfolder separately in VS Code. Each folder has its own pom.xml and builds its own WAR.
Build each from its own folder using: mvn clean package

Deploy:
- StudentRegistration/target/StudentRegistration.war
  URL: http://localhost:8080/StudentRegistration/
- StudentMarksMVC/target/StudentMarksMVC.war
  URL: http://localhost:8080/StudentMarksMVC/

Uses Jakarta Servlet API for Tomcat 10.1. No database is configured; registration demo data is stored in the HTTP session and marks are calculated for each submission.
