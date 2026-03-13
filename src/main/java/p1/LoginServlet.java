package p1;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;
import javax.servlet.annotation.WebServlet;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

protected void doPost(HttpServletRequest req,HttpServletResponse res)
throws ServletException,IOException{

String u=req.getParameter("username");
String p=req.getParameter("password");

PrintWriter out=res.getWriter();

try{

Connection con=DBConnection.getCon();

PreparedStatement ps=con.prepareStatement(
"select * from admin where username=? and password=?");

ps.setString(1,u);
ps.setString(2,p);

ResultSet rs=ps.executeQuery();
if (rs.next()) { 
    // ADD THESE TWO LINES:
    HttpSession session = req.getSession();
    session.setAttribute("adminUser", req.getParameter("username")); 

    res.sendRedirect("dashboard.jsp");
} else {
    // Change this line from index.jsp to login.jsp
    res.sendRedirect("login.jsp?msg=error"); 
}

}catch(Exception e){
e.printStackTrace();
}

}
}