<html>
<head>

<title>Admin Login</title>

<link rel="stylesheet" href="style.css">

</head>

<body>

<h1>Rental Room Management System</h1>

<div class="container">

<h2>Admin Login</h2>

<%
String error=request.getParameter("error");

if(error!=null)
{
%>

<div class="error">
Invalid Username or Password
</div>

<%
}
%>

<form action="login" method="post">

<input type="text" name="username" placeholder="Enter Username"><br>

<input type="password" name="password" placeholder="Enter Password"><br>

<input type="submit" value="Login">

</form>

</div>

</body>
</html>