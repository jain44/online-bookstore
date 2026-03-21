<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.*, java.util.HashMap" %>

<%
if(session.getAttribute("user")==null){
    response.sendRedirect("login.jsp");
}
%>

<!DOCTYPE html>
<html>
<head>
<title>Dashboard</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<style>
body{
    display:flex;
    min-height:100vh;
    background:#f4f6f9;
}

/* SIDEBAR */
.sidebar{
    width:220px;
    background:#2c3e50;
    color:white;
    padding:20px;
}
.sidebar a{
    color:white;
    display:block;
    margin:10px 0;
    text-decoration:none;
    transition:0.3s;
}
.sidebar a:hover{
    background:#34495e;
    padding:8px;
    border-radius:5px;
}

/* MAIN */
.main{
    flex:1;
    padding:20px;
}

/* DARK MODE */
.dark{
    background:#121212 !important;
    color:white;
}
.dark .card{
    background:#1e1e1e;
    color:white;
}
.dark table{
    color:white;
}

/* HOVER EFFECTS */
.card{
    transition:0.3s;
}
.card:hover{
    transform: scale(1.03);
    box-shadow:0 10px 20px rgba(0,0,0,0.2);
}

table tbody tr{
    transition:0.3s;
}
table tbody tr:hover{
    background:#e3f2fd;
    transform: scale(1.01);
}

.dark table tbody tr:hover{
    background:#333;
}

.btn{
    transition:0.3s;
}
.btn:hover{
    transform: scale(1.05);
}
</style>

</head>

<body>

<!-- SIDEBAR -->
<div class="sidebar">
    <h4>📚 Admin</h4>
    <a href="ViewBooksServlet">Dashboard</a>
    <a href="addBook.jsp">Add Book</a>
    <a href="LogoutServlet">Logout</a>

    <button onclick="toggleDark()" class="btn btn-light mt-3">
        🌙 Toggle Dark
    </button>
</div>

<!-- MAIN -->
<div class="main">

<h2>📊 Dashboard</h2>

<!-- STATS -->
<div class="row mb-4 text-center">

<div class="col-md-4">
<div class="card p-3 shadow-sm">
<h6>Total Books</h6>
<h3><%= request.getAttribute("totalBooks") %></h3>
</div>
</div>

<div class="col-md-4">
<div class="card p-3 shadow-sm">
<h6>Total Value</h6>
<h3>&#8377; <%= String.format("%.2f",(Double)request.getAttribute("totalValue")) %></h3>
</div>
</div>

<div class="col-md-4">
<div class="card p-3 shadow-sm">
<h6>Categories</h6>
<h3><%= request.getAttribute("totalCategory") %></h3>
</div>
</div>

</div>

<!-- CHART -->
<div class="card p-3 mb-4 shadow-sm">
<h5>Books by Category</h5>
<canvas id="myChart"></canvas>
</div>

<!-- 🔥 FILTER + SEARCH -->
<div class="row mb-3">

<div class="col-md-4">
<select id="categoryFilter" class="form-select">
<option value="">All Categories</option>

<%
HashSet<String> cats = new HashSet<>();
ArrayList<String[]> list2 = (ArrayList<String[]>)request.getAttribute("books");

if(list2 != null){
    for(String[] b:list2){
        cats.add(b[4]);
    }
}

for(String c: cats){
%>
<option value="<%= c %>"><%= c %></option>
<% } %>

</select>
</div>

<div class="col-md-8">
<input type="text" id="search" class="form-control" placeholder="Search books...">
</div>

</div>

<!-- TABLE -->
<div class="card shadow-sm">
<div class="card-body">

<table class="table table-hover text-center">

<thead class="table-dark">
<tr>
<th>ID</th>
<th>Title</th>
<th>Author</th>
<th>Price</th>
<th>Category</th>
<th>Qty</th>
<th>Action</th>
</tr>
</thead>

<tbody id="tableData">

<%
ArrayList<String[]> list = (ArrayList<String[]>)request.getAttribute("books");

for(String[] b:list){
%>

<tr>
<td><%= b[0] %></td>
<td><%= b[1] %></td>
<td><%= b[2] %></td>
<td>&#8377; <%= String.format("%.2f", Double.parseDouble(b[3])) %></td>
<td><%= b[4] %></td>
<td><%= b[5] %></td>

<td>
<a href="EditBookServlet?id=<%= b[0] %>" class="btn btn-warning btn-sm">Edit</a>

<a href="DeleteBookServlet?id=<%= b[0] %>" 
class="btn btn-danger btn-sm"
onclick="return confirm('Delete this book?')">
Delete
</a>
</td>
</tr>

<% } %>

</tbody>

</table>

</div>
</div>

<!-- PAGINATION -->
<div class="mt-3 text-center">

<%
int currentPage = (Integer)request.getAttribute("currentPage");
int totalPages = (Integer)request.getAttribute("totalPages");
int limit = (Integer)request.getAttribute("limit");

for(int i=1;i<=totalPages;i++){
%>

<a href="ViewBooksServlet?page=<%= i %>&limit=<%= limit %>" 
class="btn <%= (i==currentPage)?"btn-primary":"btn-outline-primary" %> btn-sm">
<%= i %>
</a>

<% } %>

</div>

</div>

<!-- JS -->

<script>

// DARK MODE
function toggleDark(){
document.body.classList.toggle("dark");
}

// FILTER
function filterTable(){

let text = document.getElementById("search").value.toLowerCase();
let category = document.getElementById("categoryFilter").value.toLowerCase();

let rows = document.querySelectorAll("#tableData tr");

rows.forEach(row=>{
let rowText = row.innerText.toLowerCase();
let rowCategory = row.children[4].innerText.toLowerCase();

let matchText = rowText.includes(text);
let matchCategory = category === "" || rowCategory === category;

row.style.display = (matchText && matchCategory) ? "" : "none";
});
}

document.getElementById("search").addEventListener("keyup", filterTable);
document.getElementById("categoryFilter").addEventListener("change", filterTable);

// CHART
let dataMap = {};

<%
HashMap<String,Integer> map =
(HashMap<String,Integer>)request.getAttribute("categoryData");

if(map != null){
    for(String key : map.keySet()){
%>
dataMap["<%= key %>"] = <%= map.get(key) %>;
<%
    }
}
%>

if(Object.keys(dataMap).length > 0){

new Chart(document.getElementById("myChart"), {
type: "bar",
data: {
labels: Object.keys(dataMap),
datasets: [{
label: "Books",
data: Object.values(dataMap),
backgroundColor: [
"#4CAF50","#2196F3","#FF9800","#E91E63","#9C27B0"
]
}]
},
options: {
animation: { duration: 1500 },
responsive:true
}
});

}

</script>

</body>
</html>