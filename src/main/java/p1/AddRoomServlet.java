package p1;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.sql.*;

@WebServlet("/addroom")
public class AddRoomServlet extends HttpServlet {

protected void doPost(HttpServletRequest req,HttpServletResponse res)
throws ServletException,IOException{

int id=Integer.parseInt(req.getParameter("id"));
String roomno=req.getParameter("roomno");
String type=req.getParameter("type");
int rent=Integer.parseInt(req.getParameter("rent"));
String status=req.getParameter("status");

PrintWriter out=res.getWriter();

try{

Connection con=DBConnection.getCon();

PreparedStatement ps=con.prepareStatement(
"insert into room values(?,?,?,?,?)");

ps.setInt(1,id);
ps.setString(2,roomno);
ps.setString(3,type);
ps.setInt(4,rent);
ps.setString(5,status);

int i=ps.executeUpdate();

if (i > 0) {
    // Redirects back to the form with a "msg" parameter in the URL
    res.sendRedirect("addRoom.jsp?msg=success");
} else {
    // Redirects back with an error parameter if it fails
    res.sendRedirect("addRoom.jsp?msg=error");
}

}catch(Exception e){
e.printStackTrace();
}

}
}