<%@ page import="java.sql.*" %>
<%@ page import="p1.DBConnection" %>

<html>
<head>
<title>View Rooms</title>
<link rel="stylesheet" href="style.css">
</head>

<body>

<h2 class="page-title">Room's List</h2>

<table border="1">

<tr>
<th>Room ID</th>
<th>Room No</th>
<th>Room Type</th>
<th>Rent</th>
<th>Status</th>
</tr>

<%
try{

Connection con=DBConnection.getCon();

Statement st=con.createStatement();

ResultSet rs=st.executeQuery("select * from room order by room_id");

while(rs.next()){
%>

<tr>

<td><%=rs.getInt(1)%></td>
<td><%=rs.getString(2)%></td>
<td><%=rs.getString(3)%></td>
<td><%=rs.getInt(4)%></td>
<td><%=rs.getString(5)%></td>

</tr>

<%
}

}catch(Exception e){
out.println(e);
}
%>

</table>

</body>
</html>