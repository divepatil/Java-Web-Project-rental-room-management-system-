package p1;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.sql.*;

@WebServlet("/addtenant")
public class AddTenantServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req,HttpServletResponse res)
    throws ServletException,IOException{

        int id=Integer.parseInt(req.getParameter("id"));
        String name=req.getParameter("name");
        String phone=req.getParameter("phone");
        String address=req.getParameter("address");
        String roomno=req.getParameter("roomno");
        String date=req.getParameter("date");

        try{
            Connection con=DBConnection.getCon();

            PreparedStatement ps=con.prepareStatement(
                "insert into tenant(id,name,phone,address,roomno,join_date) values(?,?,?,?,?,?)"
            );

            ps.setInt(1,id);
            ps.setString(2,name);
            ps.setString(3,phone);
            ps.setString(4,address);
            ps.setString(5,roomno);
            ps.setDate(6,java.sql.Date.valueOf(date));

            int i = ps.executeUpdate();

            if(i > 0) {
                PreparedStatement psUpdate = con.prepareStatement(
                    "UPDATE room SET status = 'Occupied' WHERE roomno = ?"
                );
                psUpdate.setString(1, roomno);
                psUpdate.executeUpdate();

                res.sendRedirect("addTenant.jsp?msg=success");
            }

        } catch(Exception e) {
            e.printStackTrace(); // Keep this for your Eclipse console
            res.sendRedirect("addTenant.jsp?msg=error"); // This prevents the white screen
        }
    }
}