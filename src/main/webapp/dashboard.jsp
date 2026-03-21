<%@ page contentType="text/html;charset=UTF-8" %>

<html>

<head>

<title>Dashboard</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body{
background:#f4f6f9;
}
</style>

</head>

<body>

<div class="container mt-5">

<h2>📚 BookStore Dashboard</h2>

<div class="row mt-4">

<div class="col-md-4">

<div class="card bg-primary text-white shadow">

<div class="card-body">

<h4>Total Books</h4>

<h2>${totalBooks}</h2>

</div>

</div>

</div>

</div>

<br>

<a href="ViewBooksServlet" class="btn btn-dark">
Manage Books
</a>

</div>

</body>

</html>