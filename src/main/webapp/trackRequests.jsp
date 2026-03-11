<%@ include file="layout.jsp" %>
<%@ page import="java.sql.*" %>

<h2>My Service Requests</h2>

<div class="card">

<!-- ================= FILTER SECTION ================= -->
<div style="display:flex; gap:15px; margin-bottom:25px; flex-wrap:wrap;">

    <input type="text" id="searchInput"
        placeholder="Search by ID or Description..."
        style="padding:10px; border-radius:6px; border:1px solid #ccc; width:250px;">

    <select id="categoryFilter"
        style="padding:10px; border-radius:6px; border:1px solid #ccc;">
        <option value="">All Categories</option>
        <option value="Hostel Maintenance">Hostel Maintenance</option>
        <option value="Transport Issue">Transport Issue</option>
        <option value="IT Support">IT Support</option>
        <option value="Library Issue">Library Issue</option>
        <option value="Classroom Maintenance">Classroom Maintenance</option>
    </select>

    <select id="sortFilter"
        style="padding:10px; border-radius:6px; border:1px solid #ccc;">
        <option value="latest">Latest First</option>
        <option value="pending">Pending First</option>
        <option value="resolved">Resolved First</option>
    </select>

</div>

<!-- ================= TABLE ================= -->
<table style="width:100%; border-collapse:collapse;">
<tr style="background:#1e293b;color:white;">
    <th style="padding:12px;">ID</th>
    <th style="padding:12px;">Request Type</th>
    <th style="padding:12px;">Description</th>
    <th style="padding:12px;">Status</th>
    <th style="padding:12px;">Date</th>
</tr>

<%
String userId = (String)session.getAttribute("userId");
boolean hasData = false;

try{
    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/uniserv?useSSL=false&serverTimezone=UTC",
        "root","manager");

    PreparedStatement ps = con.prepareStatement(
        "SELECT id, request_type, description, status, created_at " +
        "FROM servicerequests WHERE user_id=? ORDER BY id DESC"
    );

    ps.setString(1, userId);
    ResultSet rs = ps.executeQuery();

    while(rs.next()){
        hasData = true;
        String status = rs.getString("status");
%>

<tr data-id="<%=rs.getInt("id")%>"
    data-type="<%=rs.getString("request_type")%>"
    data-desc="<%=rs.getString("description")%>"
    data-status="<%=status%>"
    style="border-bottom:1px solid #e2e8f0;">

    <td style="padding:12px;"><%=rs.getInt("id")%></td>
    <td style="padding:12px;"><%=rs.getString("request_type")%></td>
    <td style="padding:12px;"><%=rs.getString("description")%></td>

    <td class="status-cell"
        style="padding:12px;
        color:<%= "Pending".equals(status) ? "#f59e0b" : "#16a34a" %>;
        font-weight:600;">
        <%=status%>
    </td>

    <td style="padding:12px;"><%=rs.getTimestamp("created_at")%></td>
</tr>

<%
    }

    if(!hasData){
%>
<tr>
    <td colspan="5" style="text-align:center;padding:20px;">
        No service requests submitted yet.
    </td>
</tr>
<%
    }

    con.close();

}catch(Exception e){
%>
<tr>
    <td colspan="5" style="text-align:center;padding:20px;color:red;">
        Unable to load requests.
    </td>
</tr>
<%
}
%>

</table>
</div>

<!-- ================= REAL-TIME STATUS UPDATE ================= -->
<script>
function loadStatus() {
    fetch("<%=request.getContextPath()%>/StatusServlet")
    .then(response => response.json())
    .then(data => {
        data.forEach(item => {
            let row = document.querySelector("tr[data-id='" + item.id + "']");
            if(row){
                let statusCell = row.querySelector(".status-cell");
                statusCell.innerText = item.status;

                if(item.status === "Pending"){
                    statusCell.style.color = "#f59e0b";
                } else {
                    statusCell.style.color = "#16a34a";
                }

                row.dataset.status = item.status;
            }
        });
    })
    .catch(error => console.log("Status update error"));
}

setInterval(loadStatus, 10000);



// ================= FILTER + SEARCH + SORT =================

const searchInput = document.getElementById("searchInput");
const categoryFilter = document.getElementById("categoryFilter");
const sortFilter = document.getElementById("sortFilter");

function filterAndSort() {

    let searchValue = searchInput.value.toLowerCase();
    let categoryValue = categoryFilter.value.toLowerCase();
    let sortValue = sortFilter.value;

    let rows = Array.from(document.querySelectorAll("table tr[data-id]"));

    rows.forEach(row => {

        let id = row.dataset.id;
        let type = row.dataset.type.toLowerCase();
        let desc = row.dataset.desc.toLowerCase();

        let matchSearch = id.includes(searchValue) || desc.includes(searchValue);
        let matchCategory = categoryValue === "" || type === categoryValue;

        row.style.display = (matchSearch && matchCategory) ? "" : "none";
    });

    if(sortValue === "pending"){
        rows.sort((a,b) => (a.dataset.status === "Pending" ? -1 : 1));
    }
    else if(sortValue === "resolved"){
        rows.sort((a,b) => (a.dataset.status === "Resolved" ? -1 : 1));
    }
    else{
        rows.sort((a,b) => b.dataset.id - a.dataset.id);
    }

    let table = document.querySelector("table");
    rows.forEach(row => table.appendChild(row));
}

searchInput.addEventListener("keyup", filterAndSort);
categoryFilter.addEventListener("change", filterAndSort);
sortFilter.addEventListener("change", filterAndSort);

</script>

</div>
</body>
</html>