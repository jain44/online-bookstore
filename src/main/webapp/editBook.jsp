<%@ page import="java.sql.ResultSet" %>

<%
ResultSet b = (ResultSet)request.getAttribute("book");
%>

<html>

<head>

<title>Edit Book</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

</head>

<body class="bg-light">

<div class="container mt-5">

<div class="card shadow">

<div class="card-header bg-warning">
<h4>Edit Book</h4>
</div>

<div class="card-body">

<form action="UpdateBookServlet" method="post">

<input type="hidden" name="id" value="<%= b.getInt("id") %>">

<div class="mb-3">
<label>Title</label>
<input type="text" name="title" class="form-control"
value="<%= b.getString("title") %>">
</div>

<div class="mb-3">
<label>Author</label>
<input type="text" name="author" class="form-control"
value="<%= b.getString("author") %>">
</div>

<div class="mb-3">
<label>Price</label>
<input type="text" name="price" class="form-control"
value="<%= b.getDouble("price") %>">
</div>

<div class="mb-3">
<label>Category</label>
<input type="text" name="category" class="form-control"
value="<%= b.getString("category") %>">
</div>

<div class="mb-3">
<label>Quantity</label>
<input type="text" name="quantity" class="form-control"
value="<%= b.getInt("quantity") %>">
</div>

<button class="btn btn-warning w-100">
Update Book
</button>

</form>

</div>

</div>

</div>

</body>

</html>