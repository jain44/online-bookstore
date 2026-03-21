<%
if(session.getAttribute("user")!=null){
    response.sendRedirect("ViewBooksServlet");
} else {
    response.sendRedirect("login.jsp");
}
%>