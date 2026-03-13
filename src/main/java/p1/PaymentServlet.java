package p1;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.sql.*;

@WebServlet("/payment")
public class PaymentServlet extends HttpServlet {

protected void doPost(HttpServletRequest req,HttpServletResponse res)
throws ServletException,IOException{

int pid=Integer.parseInt(req.getParameter("pid"));
int tid=Integer.parseInt(req.getParameter("tid"));
String roomno=req.getParameter("roomno");
int amount=Integer.parseInt(req.getParameter("amount"));
String date=req.getParameter("date");
String month=req.getParameter("month");

PrintWriter out=res.getWriter();

try{

Connection con=DBConnection.getCon();

PreparedStatement ps=con.prepareStatement(
"insert into payment values(?,?,?,?,?,?)");

ps.setInt(1,pid);
ps.setInt(2,tid);
ps.setString(3,roomno);
ps.setInt(4,amount);
ps.setDate(5,java.sql.Date.valueOf(date));
ps.setString(6,month);

int i=ps.executeUpdate();

if(i>0)
{
out.println("Payment Recorded Successfully");
}
else
{
out.println("Payment Failed");
}

}catch(Exception e){
e.printStackTrace();
}

}
}