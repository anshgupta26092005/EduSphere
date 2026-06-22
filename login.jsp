<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>

<%

response.setHeader("Cache-Control","no-cache,no-store,must-revalidate");

response.setHeader("Pragma","no-cache");

response.setDateHeader("Expires",0);

%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>EduSphere - Login</title>

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap"
rel="stylesheet">

<style>

/* BODY */

body{

margin:0;

font-family:'Poppins',sans-serif;

background:
linear-gradient(
120deg,
#020617,
#0f172a,
#0ea5e9
);

min-height:100vh;

}


/* NAVBAR */

.navbar{

display:flex;

justify-content:space-between;

align-items:center;

padding:18px 45px;

background:#020617;

box-shadow:0 4px 15px rgba(0,0,0,0.6);

}


.logo{

color:white;

font-size:26px;

font-weight:600;

}


.logo i{

margin-right:8px;

color:#22c55e;

}


.menu a{

color:#e2e8f0;

text-decoration:none;

margin-left:25px;

font-size:15px;

transition:0.3s;

}


.menu a:hover{

color:#22c55e;

}


/* LOGIN CARD */

.container{

width:460px;

margin:70px auto;

padding:50px;

border-radius:20px;

background:rgba(255,255,255,0.05);

border:1px solid rgba(255,255,255,0.15);

box-shadow:
0 20px 45px rgba(0,0,0,0.7);

}


/* TITLE */

h2{

text-align:center;

margin-bottom:30px;

color:white;

font-size:26px;

}


/* INPUT GROUP */

.input-group{

position:relative;

margin-bottom:25px;

}


.input-group i{

position:absolute;

top:50%;

left:20px;

transform:translateY(-50%);

color:#cbd5e1;

font-size:18px;

}


/* INPUT */

input,
select{

width:100%;

height:65px;

padding-left:60px;

border-radius:16px;

border:1px solid rgba(255,255,255,0.25);

background:#020617;

color:white;

font-size:17px;

box-sizing:border-box;

outline:none;

transition:0.3s;

}


select option{

background:white;

color:black;

}


input:focus,
select:focus{

border:1px solid #38bdf8;

box-shadow:
0 0 0 3px rgba(56,189,248,0.25);

}


/* BUTTON */

button{

width:100%;

height:60px;

border:none;

border-radius:16px;

font-size:18px;

font-weight:600;

cursor:pointer;

color:white;

background:
linear-gradient(
120deg,
#0ea5e9,
#22c55e
);

transition:0.3s;

}


button:hover{

transform:translateY(-2px);

box-shadow:
0 10px 25px rgba(0,0,0,0.6);

}


/* LINK */

.link{

text-align:center;

margin-top:25px;

color:#e2e8f0;

font-size:15px;

}


.link a{

color:#22c55e;

font-weight:600;

text-decoration:none;

}


.link a:hover{

color:#38bdf8;

}


/* ERROR */

.error{

background:#7f1d1d;

color:#fecaca;

padding:12px;

border-radius:10px;

text-align:center;

margin-bottom:20px;

}


/* MOBILE */

@media(max-width:520px){

.container{

width:90%;

padding:35px;

}

}

</style>

</head>

<body>


<!-- NAVBAR -->

<div class="navbar">

<div class="logo">

<a href="index.jsp"
style="color:white;text-decoration:none;">

<i class="fa-solid fa-graduation-cap"></i>

EduSphere

</a>

</div>


<div class="menu">

<a href="index.jsp">Home</a>

<a href="register.jsp">Register</a>

<a href="login.jsp">Login</a>

</div>

</div>



<!-- LOGIN FORM -->

<div class="container">

<h2>Login to EduSphere</h2>


<%

String error=request.getParameter("error");

if(error!=null){

%>

<p class="error">

Invalid Email or Password

</p>

<%

}

%>



<form action="LoginServlet"
method="post"
autocomplete="off">


<!-- ROLE -->

<div class="input-group">

<i class="fa fa-user-tag"></i>

<select name="role" required>

<option value="">

Select Role

</option>

<option value="student">

Student

</option>

<option value="teacher">

Teacher

</option>

<option value="admin">

Admin

</option>

</select>

</div>



<!-- EMAIL -->

<div class="input-group">

<i class="fa fa-envelope"></i>

<input
type="email"
name="email"
placeholder="Email Address"
autocomplete="off"
required>

</div>



<!-- PASSWORD -->

<div class="input-group">

<i class="fa fa-lock"></i>

<input
type="password"
name="password"
placeholder="Password"
autocomplete="new-password"
required>

</div>



<button type="submit">

Login

</button>

</form>



<div class="link">

New user?

<a href="register.jsp">

Create account

</a>

</div>


</div>



<script>

window.onload=function(){

document.querySelector("form").reset();

}

</script>


</body>

</html>