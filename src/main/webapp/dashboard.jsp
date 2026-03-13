

<%
    if (session.getAttribute("adminUser") == null) {
        response.sendRedirect("index.jsp");
        return; 
    }
%>

<html>

<head>

<title>Admin Dashboard</title>

<link rel="stylesheet" href="style.css">

</head>

<body>

<h1>Rental Room Management System</h1>

<h2 style="text-align:center;">Admin Dashboard</h2>

<div class="dashboard-grid">

<div class="card">
<img src="images/room.png">
<a href="addRoom.jsp">Add Room</a>
</div>

<div class="card">
<img src="images/view.png">
<a href="viewRooms.jsp">View Rooms</a>
</div>

<div class="card">
<img src="images/payment.png">
<a href="payment.jsp">Rent Payment</a>
</div>

<div class="card">
<img src="images/tenant.png">
<a href="addTenant.jsp">Add Tenant</a>
</div>

<div class="card">
<img src="images/view.png">
<a href="viewTenants.jsp">View Tenants</a>
</div>


<div class="card">
<img src="images/logout.png">
<a href="logout.jsp">Logout</a>
</div>

</div>

</body>

</html>