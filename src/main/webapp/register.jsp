<!DOCTYPE html>
<html>
<head>
<title>Register - UniServ</title>

<style>
body{
    margin:0;
    font-family:'Segoe UI';
    background:#f4f7fa;
    display:flex;
    justify-content:center;
    align-items:center;
    height:100vh;
}

.container{
    width:400px;
    background:white;
    padding:30px;
    border-radius:10px;
    box-shadow:0 5px 20px rgba(0,0,0,0.1);
}

h2{
    text-align:center;
    margin-bottom:20px;
}

input, select{
    width:100%;
    padding:10px;
    margin-bottom:15px;
    border-radius:6px;
    border:1px solid #ccc;
}

button{
    width:100%;
    padding:10px;
    background:#2563eb;
    color:white;
    border:none;
    border-radius:6px;
    cursor:pointer;
}

button:hover{
    background:#1d4ed8;
}
</style>
</head>

<body>

<div class="container">
<h2>Create Account</h2>

<form action="RegisterServlet" method="post">

<select name="role" required>
<option value="">Select Role</option>
<option value="student">Student</option>
<option value="faculty">Faculty</option>
</select>

<input type="text" name="userId" placeholder="Roll No / Emp ID" required>

<input type="password" name="password" placeholder="Password" required>

<button type="submit">Register</button>

</form>

<p style="text-align:center;margin-top:10px;">
Already have account? <a href="index.jsp">Login</a>
</p>

</div>

</body>
</html>