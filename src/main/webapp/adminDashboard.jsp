<%@ include file="layout.jsp" %>
<%@ page import="java.sql.*" %>

<h2>Admin Control Panel</h2>

<div class="card">

<table style="width:100%; border-collapse:collapse;">

<tr style="background:#1e293b;color:white;">
<th style="padding:12px;">ID</th>
<th style="padding:12px;">User</th>
<th style="padding:12px;">Request</th>
<th style="padding:12px;">Description</th>
<th style="padding:12px;">Status</th>
<th style="padding:12px;">Action</th>
</tr>

<%
try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/uniserv?useSSL=false&serverTimezone=UTC",
"root","manager");

PreparedStatement ps = con.prepareStatement(
"SELECT * FROM servicerequests ORDER BY created_at DESC");

ResultSet rs = ps.executeQuery();

while(rs.next()){

String status = rs.getString("status");
%>

<tr style="border-bottom:1px solid #e2e8f0;">

<td style="padding:12px;"><%=rs.getInt("id")%></td>

<td style="padding:12px;"><%=rs.getString("user_id")%></td>

<td style="padding:12px;"><%=rs.getString("request_type")%></td>

<td style="padding:12px;"><%=rs.getString("description")%></td>

<td style="padding:12px;
color:<%=
"Pending".equals(status) ? "#f59e0b" :
"In Progress".equals(status) ? "#3b82f6" :
"#16a34a"
%>;
font-weight:600;">
<%=status%>
</td>

<td style="padding:12px;">

<% if("Pending".equals(status)){ %>

<a href="UpdateStatusServlet?id=<%=rs.getInt("id")%>&status=In Progress"
style="background:#3b82f6;color:white;padding:6px 12px;border-radius:6px;text-decoration:none;">
In Progress
</a>

<% } else if("In Progress".equals(status)){ %>

<a href="UpdateStatusServlet?id=<%=rs.getInt("id")%>&status=Resolved"
style="background:#16a34a;color:white;padding:6px 12px;border-radius:6px;text-decoration:none;">
Resolve
</a>

<% } %>

</td>

</tr>

<%
}

con.close();

}catch(Exception e){
out.println("Error loading requests");
}
%>

</table>

</div>

</div>
</body>
</html>