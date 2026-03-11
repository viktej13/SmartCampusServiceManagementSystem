<%@ page import="java.sql.*" %>
<%@ page session="true" %>

<%
String user = (String) session.getAttribute("userId");
String role = (String) session.getAttribute("role");

if(user == null){
    response.sendRedirect("index.jsp");
    return;
}

int total = 0;
int pending = 0;
int resolved = 0;

try{
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/uniserv?useSSL=false&serverTimezone=UTC",
        "root",
        "manager"
    );

    PreparedStatement ps = con.prepareStatement(
        "SELECT status FROM servicerequests WHERE user_id=?"
    );

    ps.setString(1,user);
    ResultSet rs = ps.executeQuery();

    while(rs.next()){
        total++;
        if("Pending".equals(rs.getString("status"))) pending++;
        if("Resolved".equals(rs.getString("status"))) resolved++;
    }

    con.close();

}catch(Exception e){}
%>

<!DOCTYPE html>
<html>
<head>
<title>UniServ Dashboard</title>

<style>
body{
    margin:0;
    font-family:'Segoe UI';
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
    padding-top:20px;
    position:fixed;
    color:white;
}

.sidebar a{
    display:block;
    padding:12px 20px;
    color:#cbd5e1;
    text-decoration:none;
}

.sidebar a:hover{
    background:#334155;
}

.main{
    margin-left:220px;
    padding:30px;
}

.cards{
    display:flex;
    gap:20px;
    margin-top:30px;
}

.card{
    flex:1;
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
        <b><%=user%></b> |
        <a href="LogoutServlet" style="color:#f87171;">Logout</a>
    </div>
</div>

<div class="sidebar">
    <a href="dashboard.jsp">Dashboard</a>
    <a href="submitRequest.jsp">Submit Request</a>
    <a href="trackRequests.jsp">My Requests</a>
</div>

<div class="main">
    <h2>Welcome back, <%=user%></h2>
    <p>Role: <%=role%></p>

    <div class="cards">
        <div class="card">
            <h2><%=total%></h2>
            <p>Total Requests</p>
        </div>

        <div class="card">
            <h2><%=pending%></h2>
            <p>Pending</p>
        </div>

        <div class="card">
            <h2><%=resolved%></h2>
            <p>Resolved</p>
        </div>
    </div>
</div>

</body>
</html>