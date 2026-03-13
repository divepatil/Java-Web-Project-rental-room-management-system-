<html>
<head>

<title>Add Room</title>
<link rel="stylesheet" href="style.css">

</head>

<body>

<h1>Rental Room Management System</h1>

<div class="form-container">

<% 
    String msg = request.getParameter("msg");
    if("success".equals(msg)) { 
%>
    <div style="background-color: #d4edda; color: #155724; padding: 15px; border: 1px solid #c3e6cb; border-radius: 5px; margin-bottom: 20px; text-align: center; font-weight: bold;">
        ✔ Room Added Successfully!
    </div>
<% 
    } else if("error".equals(msg)) { 
%>
    <div style="background-color: #f8d7da; color: #721c24; padding: 15px; border: 1px solid #f5c6cb; border-radius: 5px; margin-bottom: 20px; text-align: center; font-weight: bold;">
        ✖ Error: Room Not Added. Please try again.
    </div>
<% } %>

<h2>Add Room</h2>

<form action="addroom" method="post">

    <!-- Add this if your DB requires a manual ID -->
    <div class="form-group">
        <label>Room ID</label>
        <input type="number" name="id" required> 
    </div>

    <div class="form-group">
        <label>Room Number</label>
        <input type="text" name="roomno" required>
    </div>

    <div class="form-group">
        <label>Room Type</label>
        <input type="text" name="type" required>
    </div>

    <div class="form-group">
        <label>Price/Rent</label>
        <!-- Changed name="price" to name="rent" to match Servlet -->
        <input type="number" name="rent" required>
    </div>

    <div class="form-group">
        <label>Status</label>
        <input type="text" name="status" required>
    </div>

    <input type="submit" value="Add Room">

</form>


</div>

</body>
</html>