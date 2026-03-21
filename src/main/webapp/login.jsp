<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>

<title>Admin Login</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body{
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background: linear-gradient(135deg,#4facfe,#00f2fe);
}
.card{
    width:350px;
    border-radius:15px;
}
</style>

</head>

<body>

<div class="card shadow p-4">

<h3 class="text-center mb-3">Admin Login</h3>

<form action="LoginServlet" method="post">

<input type="text" name="username" class="form-control mb-3" placeholder="Username" required>

<input type="password" name="password" class="form-control mb-3" placeholder="Password" required>

<button class="btn btn-primary w-100">Login</button>

</form>

<%
if(request.getParameter("error")!=null){
%>
<p class="text-danger text-center mt-2">Invalid Credentials</p>
<% } %>

</div>

</body>
</html>