<%
if(session.getAttribute("user")==null){
    response.sendRedirect("login.jsp");
}
%>
<!DOCTYPE html>
<html>
<head>

<title>Add Book</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

</head>

<body class="bg-light">

<div class="container mt-5">

<div class="card shadow p-4">

<h3 class="text-center mb-4">Add New Book</h3>

<form action="AddBookServlet" method="post">

<input type="text" name="title" placeholder="Title" class="form-control mb-3" required>
<input type="text" name="author" placeholder="Author" class="form-control mb-3" required>
<input type="number" step="0.01" name="price" placeholder="Price" class="form-control mb-3" required>
<input type="text" name="category" placeholder="Category" class="form-control mb-3" required>
<input type="number" name="quantity" placeholder="Quantity" class="form-control mb-3" required>

<button class="btn btn-primary w-100">Add Book</button>

</form>

</div>

</div>

</body>
</html>