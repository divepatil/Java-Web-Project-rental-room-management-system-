<html>
<head>

<title>Rent Payment</title>
<link rel="stylesheet" href="style.css">

</head>

<body>

<h1>Rental Room Management System</h1>

<div class="form-container">

<h2>Rent Payment</h2>

<form action="payment" method="post">

<div class="form-group">
<label>Payment ID</label>
<input type="text" name="pid">
</div>

<div class="form-group">
<label>Tenant ID</label>
<input type="text" name="tid">
</div>

<div class="form-group">
<label>Room Number</label>
<input type="text" name="roomno">
</div>

<div class="form-group">
<label>Amount</label>
<input type="text" name="amount">
</div>

<div class="form-group">
<label>Payment Date</label>
<input type="date" name="date">
</div>

<div class="form-group">
<label>Month</label>
<input type="text" name="month">
</div>

<input type="submit" value="Pay Rent">

</form>

</div>

</body>
</html>