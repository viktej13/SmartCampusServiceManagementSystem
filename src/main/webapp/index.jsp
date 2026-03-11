<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>UniServ - Campus Service Portal</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">

<style>
body{
    margin:0;
    height:100vh;
    background:#f4f6fb;
    display:flex;
    justify-content:center;
    align-items:center;
    font-family:'Segoe UI',sans-serif;
    overflow:hidden;
}

.shape{
    position:absolute;
    border-radius:50%;
    opacity:0.15;
    animation:float 6s ease-in-out infinite;
}

.shape1{
    width:200px;
    height:200px;
    background:#0d6efd;
    top:10%;
    left:5%;
}

.shape2{
    width:150px;
    height:150px;
    background:#6610f2;
    bottom:10%;
    right:5%;
    animation-delay:2s;
}

@keyframes float{
0%,100%{transform:translateY(0)}
50%{transform:translateY(-20px)}
}

.login-wrapper{
    display:flex;
    width:900px;
    background:white;
    border-radius:20px;
    box-shadow:0 15px 40px rgba(0,0,0,0.1);
    overflow:hidden;
}

.left-panel{
    width:45%;
    background:linear-gradient(135deg,#0d6efd,#6610f2);
    color:white;
    padding:40px;
    display:flex;
    flex-direction:column;
    justify-content:center;
}

.right-panel{
    width:55%;
    padding:40px;
}

.role-btn{
    cursor:pointer;
    padding:6px 15px;
    border-radius:20px;
    transition:0.3s;
    font-weight:500;
}

.active-role{
    background:#0d6efd;
    color:white;
}

.btn-login{
    background:#0d6efd;
    color:white;
    font-weight:600;
    border-radius:25px;
}

.footer-text{
    font-size:12px;
    color:#888;
    text-align:center;
    margin-top:20px;
}
</style>
</head>

<body>

<div class="shape shape1"></div>
<div class="shape shape2"></div>

<div class="login-wrapper">

<!-- LEFT PANEL -->
<div class="left-panel">
<h2>Welcome to UniServ</h2>
<p>Digital Campus Service Management System for students and faculty.</p>
<p class="mt-3">Submit requests. Track status. Stay connected.</p>
</div>

<!-- RIGHT PANEL -->
<div class="right-panel">

<h4 class="mb-3">Login</h4>

<div class="d-flex gap-3 mb-4">

<div id="studentBtn" class="role-btn active-role" onclick="student()">
Student
</div>

<div id="facultyBtn" class="role-btn" onclick="faculty()">
Faculty
</div>

<div id="adminBtn" class="role-btn" onclick="admin()">
Admin
</div>

</div>

<form action="LoginServlet" method="post">

<input type="hidden" id="role" name="role" value="student">

<div class="mb-3">

<label id="idLabel">
<i class="fa-solid fa-id-card"></i> Roll Number
</label>

<input type="text"
id="userId"
name="userId"
class="form-control"
placeholder="Enter Roll Number"
required>

</div>

<div class="mb-4">

<label>
<i class="fa-solid fa-lock"></i> Password
</label>

<input type="password"
name="password"
class="form-control"
placeholder="Enter Password"
required>

</div>

<button class="btn btn-login w-100 py-2">
Login
</button>

<p>
Don't have account? <a href="register.jsp">Register</a>
</p>

</form>

<div class="footer-text">
© 2026 UniServ | Campus Digital Solutions
</div>

</div>

</div>

<script>

function student(){

document.getElementById("idLabel").innerHTML =
'<i class="fa-solid fa-id-card"></i> Roll Number';

document.getElementById("userId").placeholder =
"Enter Roll Number";

document.getElementById("role").value="student";

document.getElementById("studentBtn").classList.add("active-role");
document.getElementById("facultyBtn").classList.remove("active-role");
document.getElementById("adminBtn").classList.remove("active-role");

}

function faculty(){

document.getElementById("idLabel").innerHTML =
'<i class="fa-solid fa-id-badge"></i> Employee ID';

document.getElementById("userId").placeholder =
"Enter Employee ID";

document.getElementById("role").value="faculty";

document.getElementById("facultyBtn").classList.add("active-role");
document.getElementById("studentBtn").classList.remove("active-role");
document.getElementById("adminBtn").classList.remove("active-role");

}

function admin(){

document.getElementById("idLabel").innerHTML =
'<i class="fa-solid fa-user-shield"></i> Admin ID';

document.getElementById("userId").placeholder =
"Enter Admin ID";

document.getElementById("role").value="admin";

document.getElementById("adminBtn").classList.add("active-role");
document.getElementById("studentBtn").classList.remove("active-role");
document.getElementById("facultyBtn").classList.remove("active-role");

}

</script>

</body>
</html>