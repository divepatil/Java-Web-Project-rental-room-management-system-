<%@ page import="java.sql.*" %>
<%@ page import="p1.DBConnection" %>

<html>
<head>
<title>Tenant List</title>
<link rel="stylesheet" href="style.css">
</head>

<body>

<h2 class="page-title">View Tenants</h2>

<table border="1">

<tr>
<th>ID</th>
<th>Name</th>
<th>Phone</th>
<th>Address</th>
<th>Room No</th>
<th>Join Date</th>
</tr>

<%
try{

Connection con = DBConnection.getCon();
Statement st = con.createStatement();

ResultSet rs = st.executeQuery("select * from tenant order by roomno");

while(rs.next()){
%>

<tr>
<td><%=rs.getInt(1)%></td>
<td><%=rs.getString(2)%></td>
<td><%=rs.getString(3)%></td>
<td><%=rs.getString(4)%></td>
<td><%=rs.getString(5)%></td>
<td><%=rs.getDate(6)%></td>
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