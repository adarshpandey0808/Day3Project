package com.day3.marks.controller;
import com.day3.marks.model.Student;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
@WebServlet("/calculate")
public class MarksServlet extends HttpServlet {
 protected void doPost(HttpServletRequest req,HttpServletResponse res)throws ServletException,IOException{
  req.setCharacterEncoding("UTF-8");
  String name=req.getParameter("name"),roll=req.getParameter("rollNumber");
  try{
   int java=Integer.parseInt(req.getParameter("java")),dbms=Integer.parseInt(req.getParameter("dbms")),web=Integer.parseInt(req.getParameter("web"));
   if(name==null||name.trim().isEmpty()||roll==null||roll.trim().isEmpty())throw new IllegalArgumentException("Enter student name and roll number.");
   if(!valid(java)||!valid(dbms)||!valid(web))throw new IllegalArgumentException("Marks must be between 0 and 100.");
   Student student=new Student(name.trim(),roll.trim(),java,dbms,web);
   req.setAttribute("student",student);req.getRequestDispatcher("/result.jsp").forward(req,res);
  }catch(NumberFormatException e){req.setAttribute("error","Enter a valid mark for all three subjects.");req.getRequestDispatcher("/index.jsp").forward(req,res);}
   catch(IllegalArgumentException e){req.setAttribute("error",e.getMessage());req.getRequestDispatcher("/index.jsp").forward(req,res);}
 }
 private boolean valid(int n){return n>=0&&n<=100;}
}
