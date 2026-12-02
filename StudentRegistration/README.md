# Student Registration — JSP and Servlet Integration
Build: `mvn clean package`
Deploy `target/StudentRegistration.war` to Tomcat 10.1 `webapps`.
Open `http://localhost:8080/StudentRegistration/`.
The JSP form submits by HTTP POST to `RegistrationServlet`, which validates the details and forwards to the confirmation JSP. Demo records are kept in the current HTTP session, not a database.
