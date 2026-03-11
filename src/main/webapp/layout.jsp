<%@ page session="true" %>
<%
response.setHeader("Cache-Control","no-cache,no-store,must-revalidate");
response.setHeader("Pragma","no-cache");
response.setDateHeader("Expires",0);

String user = (String)session.getAttribute("userId");
String role = (String)session.getAttribute("role");

if(user == null){
    response.sendRedirect("index.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>UniServ</title>

<style>
body{
    margin:0;
    font-family:'Segoe UI',sans-serif;
    background:#f4f7fa;
}

.navbar{
    background:#0f172a;
    color:white;
    padding:15px 30px;
    display:flex;
    justify-content:space-between;
}

.sidebar{
    width:220px;
    background:#1e293b;
    height:100vh;
    position:fixed;
    top:60px;
    left:0;
    padding-top:20px;
}

.sidebar a{
    display:block;
    padding:12px 20px;
    color:#cbd5e1;
    text-decoration:none;
}

.sidebar a:hover{
    background:#334155;
    color:white;
}

.main{
    margin-left:220px;
    margin-top:60px;
    padding:30px;
}

.card{
    background:white;
    padding:20px;
    border-radius:10px;
    box-shadow:0 4px 10px rgba(0,0,0,0.05);
}
</style>
</head>

<body>

<div class="navbar">
    <div>UniServ - Campus Service Portal</div>
    <div>
        <b><%=session.getAttribute("userId")%></b> |
        <a href="LogoutServlet" style="color:#f87171;">Logout</a>
    </div>
</div>

<div class="sidebar">

<a href="dashboard.jsp">Dashboard</a>

<a href="submitRequest.jsp">Submit Request</a>

<a href="trackRequests.jsp">My Requests</a>

<% if("admin".equals(session.getAttribute("role"))){ %>

<a href="adminDashboard.jsp">Admin Panel</a>

<% } %>

</div>

<div class="main">