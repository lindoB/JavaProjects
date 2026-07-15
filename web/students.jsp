<%-- 
    Document   : students
    Created on : Jul 13, 2026, 1:53:34 AM
    Author     : BC-STUDENT
--%>



<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List" %>
<%@page import="model.Student" %>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <<link rel="stylesheet" href="css/style.css"/>
    </head>
    <body>
        <!--<h1>Hello World!</h1>-->
 
    
    <h1>Registered STudents Table</h1>
    <table>
        <tr>
            <th>Student ID</th> <th>Name</th>
            <th>SUrname</th><th>EMail</th>
            <th>Phone</th><th>COurse</th>
        </tr>
        
        <!--Fetch Data from the LIst-->
          <% 
                List<Student> st = (List<Student>)request.getAttribute("students");
                for(Student s: st){
            %>
        <tr>
            <td><%= s.getStudentID()%></td>
            <td><%= s.getFirstName()%></td>
            <td><%= s.getLastName()%></td>
            <td><%= s.getPhone()%></td>
            <td><%= s.getEmail()%></td>
            <td><%= s.getPhone()%></td>
            <td><%= s.getCourse()%></td>
        </tr>
        <%
            }%>
        
    </table>
    
       </body>
</html>

