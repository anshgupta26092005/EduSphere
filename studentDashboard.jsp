<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>
<%@ page import="DB.DBCon" %>

<%

/* SESSION & CACHE CONTROL */

response.setHeader("Cache-Control",
"no-cache,no-store,must-revalidate");

response.setHeader("Pragma","no-cache");

response.setDateHeader("Expires",0);

/* SESSION USER */

String user=(String)session.getAttribute("user");

String email=(String)session.getAttribute("email");

/* LOGIN CHECK */

if(user==null){

response.sendRedirect("login.jsp");

return;

}

/* ENROLLED COURSES */

int enrolledCourses=0;

try{

DBCon db=new DBCon();

PreparedStatement ps=db.con.prepareStatement(

"select count(*) from enrollments where email=?"

);

ps.setString(1,email);

ResultSet rs=ps.executeQuery();

if(rs.next()){

enrolledCourses=rs.getInt(1);

}

}
catch(Exception e){

e.printStackTrace();

}

%>

<!DOCTYPE html>
<html>

<head>

<title>Student Dashboard</title>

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

color:white;

}


/* NAVBAR */

.navbar{

background:#020617;

padding:18px 40px;

display:flex;

justify-content:space-between;

align-items:center;

box-shadow:0 4px 15px rgba(0,0,0,0.6);

}


.logo{

font-size:24px;

font-weight:600;

}


.logo i{

color:#22c55e;

margin-right:8px;

}


.top-menu a{

color:white;

text-decoration:none;

margin-left:20px;

font-size:15px;

transition:0.3s;

}


.top-menu a:hover{

color:#22c55e;

}


/* SIDEBAR */

.sidebar{

width:230px;

height:100vh;

background:rgba(255,255,255,0.05);

border-right:1px solid rgba(255,255,255,0.1);

position:fixed;

padding-top:25px;

backdrop-filter:blur(12px);

}


.sidebar a{

display:block;

color:#e2e8f0;

padding:15px 25px;

text-decoration:none;

font-size:15px;

transition:0.3s;

}


.sidebar a i{

margin-right:10px;

}


.sidebar a:hover{

background:rgba(255,255,255,0.08);

color:#22c55e;

}


/* CONTENT */

.content{

margin-left:230px;

padding:35px;

}


/* CARD */

.card{

background:rgba(255,255,255,0.05);

border:1px solid rgba(255,255,255,0.15);

padding:25px;

margin-bottom:22px;

border-radius:18px;

box-shadow:
0 10px 25px rgba(0,0,0,0.6);

transition:0.3s;

}


.card:hover{

transform:translateY(-4px);

}


/* GRID */

.grid{

display:grid;

grid-template-columns:
repeat(auto-fit,minmax(230px,1fr));

gap:20px;

}


/* MINI CARD */

.mini-card{

padding:22px;

border-radius:16px;

font-size:15px;

font-weight:600;

text-align:center;

}


/* COLORS */

.c1{
background:linear-gradient(120deg,#6366f1,#4f46e5);
}

.c2{
background:linear-gradient(120deg,#10b981,#059669);
}

.c3{
background:linear-gradient(120deg,#06b6d4,#0891b2);
}

.c4{
background:linear-gradient(120deg,#f97316,#ea580c);
}


/* BUTTON */

.btn{

padding:12px 22px;

border:none;

border-radius:12px;

background:
linear-gradient(
120deg,
#0ea5e9,
#22c55e
);

color:white;

cursor:pointer;

font-size:15px;

margin-top:12px;

margin-right:10px;

transition:0.3s;

}


.btn:hover{

transform:translateY(-2px);

box-shadow:
0 8px 20px rgba(0,0,0,0.6);

}


/* RESPONSIVE */

@media(max-width:900px){

.sidebar{

width:100%;

height:auto;

position:relative;

display:flex;

justify-content:space-around;

}

.content{

margin-left:0;

}

}

</style>

</head>

<body>


<!-- NAVBAR -->

<div class="navbar">

<div class="logo">

<i class="fa-solid fa-graduation-cap"></i>

EduSphere

</div>


<div class="top-menu">

<a href="profile.jsp">

<i class="fa fa-user"></i>

Profile

</a>


<a href="LogoutServlet">

<i class="fa fa-sign-out"></i>

Logout

</a>

</div>

</div>



<!-- SIDEBAR -->

<div class="sidebar">

<a href="studentDashboard.jsp">

<i class="fa fa-home"></i>

Dashboard

</a>

<a href="courses.jsp">

<i class="fa fa-book"></i>

Courses

</a>

<a href="myCourses.jsp">

<i class="fa fa-list"></i>

My Courses

</a>

<a href="profile.jsp">

<i class="fa fa-user"></i>

Profile

</a>

</div>



<!-- CONTENT -->

<div class="content">


<div class="card">

<h2>

Welcome, <%=user%> 👋

</h2>

<p>

"Small daily improvements become massive success over time." 🚀

</p>

<p>

"Your future is created by what you learn today." 📚

</p>

<p>

"Discipline beats motivation when dreams get serious." 🔥

</p>

<p>

"Code. Learn. Build. Repeat." 💻

</p>

</div>



<div class="card">

<h3>Learning Journey</h3>

<div class="grid">

<div class="mini-card c1">

<a href="courses.jsp"
style="color:white;text-decoration:none;display:block;">

📚 Explore Courses

</a>

</div>


<div class="mini-card c2">

<a href="courses.jsp"
style="color:white;text-decoration:none;display:block;">

🚀 Start Learning

</a>

</div>


<div class="mini-card c3">

🎯 Track Skills

</div>


<div class="mini-card c4">

🏆 Achieve Goals

</div>

</div>

</div>



<div class="card">

<h3>Quick Actions</h3>

<button class="btn"
onclick="location.href='courses.jsp'">

Browse Courses

</button>


<button class="btn"
onclick="location.href='myCourses.jsp'">

View My Courses

</button>


<button class="btn"
onclick="location.href='profile.jsp'">

Edit Profile

</button>

</div>


</div>



<script>

/* BACK BUTTON BLOCK */

history.pushState(null,null,location.href);

window.onpopstate=function(){

location.href='login.jsp';

};

</script>


</body>

</html>