<%@ include file="layout.jsp" %>

<style>
.form-card{
    max-width:720px;
    background:white;
    padding:40px;
    border-radius:18px;
    box-shadow:0 20px 40px rgba(0,0,0,0.06);
}

.form-group{
    margin-bottom:25px;
}

.form-group label{
    font-weight:600;
    display:block;
    margin-bottom:8px;
    color:#334155;
}

.form-control{
    width:100%;
    padding:14px;
    border-radius:10px;
    border:1px solid #d1d5db;
    font-size:14px;
    transition:0.3s;
}

.form-control:focus{
    border-color:#2563eb;
    outline:none;
    box-shadow:0 0 0 3px rgba(37,99,235,0.15);
}

textarea.form-control{
    height:140px;
    resize:none;
}

.submit-btn{
    background:linear-gradient(135deg,#2563eb,#1d4ed8);
    color:white;
    border:none;
    padding:14px 30px;
    border-radius:10px;
    font-weight:600;
    cursor:pointer;
    transition:0.3s;
}

.submit-btn:hover{
    transform:translateY(-2px);
    box-shadow:0 10px 20px rgba(37,99,235,0.3);
}
</style>

<h2 style="margin-bottom:30px;">Submit Campus Service Request</h2>

<div class="card form-card">

<form action="<%=request.getContextPath()%>/AddRequestServlet" method="post">

<div class="form-group">
<label>Request Type</label>
<select name="request_type" required class="form-control">
<option value="">-- Select Request Type --</option>
<option>Hostel Maintenance</option>
<option>Transport Issue</option>
<option>IT Support</option>
<option>Library Issue</option>
<option>Classroom Maintenance</option>
</select>
</div>

<div class="form-group">
<label>Description</label>
<textarea name="description" 
          placeholder="Describe your issue clearly..." 
          required 
          class="form-control"></textarea>
</div>

<button type="submit" class="submit-btn">
    Submit Request 
</button>

</form>
</div>

</div>
</body>
</html>