<%@ page contentType="text/html; charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>

<title>Sign Up</title>

<meta charset="UTF-8">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body{
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background: linear-gradient(135deg,#43cea2,#185a9d);
}
.card{
    width:380px;
    border-radius:15px;
}
</style>

</head>

<body>

<div class="card shadow p-4">

<h3 class="text-center mb-3">Create Account</h3>

<form action="SignupServlet" method="post">

<input type="text" name="username" placeholder="Username" class="form-control mb-3" required>

<input type="password" name="password" placeholder="Password" class="form-control mb-3" required>

<select name="role" class="form-control mb-3">
    <option value="user">User</option>
    <option value="admin">Admin</option>
</select>

<button class="btn btn-success w-100">Sign Up</button>

</form>

<p class="text-center mt-3">
Already have an account? 
<a href="login.jsp">Login</a>
</p>

</div>

</body>
</html>