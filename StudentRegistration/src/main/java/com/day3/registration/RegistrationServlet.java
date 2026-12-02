package com.day3.registration;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
@WebServlet("/register")
public class RegistrationServlet extends HttpServlet {
 @SuppressWarnings("unchecked")
 protected void doPost(HttpServletRequest req,HttpServletResponse res)throws ServletException,IOException{
  req.setCharacterEncoding("UTF-8");
  String name=req.getParameter("name"),roll=req.getParameter("rollNumber"),email=req.getParameter("email"),course=req.getParameter("course"),phone=req.getParameter("phone");
  if(blank(name)||blank(roll)||blank(email)||blank(course)||blank(phone)){
   req.setAttribute("error","Please complete all fields.");req.getRequestDispatcher("/index.jsp").forward(req,res);return;
  }
  HttpSession session=req.getSession();
  List<Student> list=(List<Student>)session.getAttribute("students");
  if(list==null){list=new ArrayList<>();session.setAttribute("students",list);}
  for(Student s:list)if(s.getRollNumber().equalsIgnoreCase(roll.trim())){
   req.setAttribute("error","This roll number is already registered in this session.");req.getRequestDispatcher("/index.jsp").forward(req,res);return;
  }
  Student student=new Student(name.trim(),roll.trim(),email.trim(),course,phone.trim());
  list.add(student);req.setAttribute("student",student);req.getRequestDispatcher("/success.jsp").forward(req,res);
 }
 private boolean blank(String s){return s==null||s.trim().isEmpty();}
}
