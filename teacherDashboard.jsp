<%@ page import="java.sql.*" %>
<%@ page import="DB.DBCon" %>

<%

/* CACHE CONTROL */

response.setHeader("Cache-Control",
"no-cache,no-store,must-revalidate");

response.setHeader("Pragma","no-cache");

response.setDateHeader("Expires",0);

/* SESSION CHECK */

String teacher=(String)session.getAttribute("user");

String role=(String)session.getAttribute("role");

if(teacher==null || role==null){

response.sendRedirect("login.jsp");

return;

}

/* ONLY TEACHER ACCESS */

if(!role.equals("teacher")){

response.sendRedirect("login.jsp");

return;

}

/* DATABASE STATS */

int totalCourses=0;
int totalStudents=0;
int totalEnrollments=0;

Connection con=null;

try{

DBCon db=new DBCon();

con=db.con;

/* TOTAL COURSES */

PreparedStatement ps1=con.prepareStatement(
"select count(*) from course"
);

ResultSet rs1=ps1.executeQuery();

if(rs1.next()){

totalCourses=rs1.getInt(1);

}


/* TOTAL STUDENTS */

PreparedStatement ps2=con.prepareStatement(
"select count(distinct email) from enrollments"
);

ResultSet rs2=ps2.executeQuery();

if(rs2.next()){

totalStudents=rs2.getInt(1);

}


/* TOTAL ENROLLMENTS */

PreparedStatement ps3=con.prepareStatement(
"select count(*) from enrollments"
);

ResultSet rs3=ps3.executeQuery();

if(rs3.next()){

totalEnrollments=rs3.getInt(1);

}

}
catch(Exception e){

out.println(e);

}

%>


<!DOCTYPE html>
<html>

<head>

<title>EduSphere Teacher Dashboard</title>

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap"
rel="stylesheet">

<style>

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

background:rgba(2,6,23,0.9);

padding:18px 40px;

display:flex;

justify-content:space-between;

align-items:center;

box-shadow:0 4px 20px rgba(0,0,0,0.6);

backdrop-filter:blur(8px);

}


.logo{

font-size:22px;

font-weight:600;

display:flex;

align-items:center;

gap:8px;

}


.logo i{

color:#22c55e;

}


.teacher-name{

font-size:14px;

opacity:.9;

}


/* SIDEBAR */

.sidebar{

width:240px;

height:100vh;

position:fixed;

background:rgba(255,255,255,0.05);

padding-top:25px;

backdrop-filter:blur(10px);

}


.sidebar a{

display:block;

padding:15px 25px;

color:#e2e8f0;

text-decoration:none;

transition:.3s;

font-size:15px;

}


.sidebar a:hover{

background:rgba(255,255,255,0.08);

color:#22c55e;

}


/* CONTENT */

.content{

margin-left:240px;

padding:40px;

}


/* GRID */

.grid{

display:grid;

grid-template-columns:
repeat(auto-fit,minmax(220px,1fr));

gap:20px;

}


/* STAT CARDS */

.stat{

padding:22px;

border-radius:16px;

font-weight:600;

text-align:center;

font-size:18px;

box-shadow:0 8px 25px rgba(0,0,0,0.5);

}

.s1{
background:linear-gradient(120deg,#6366f1,#4f46e5);
}

.s2{
background:linear-gradient(120deg,#10b981,#059669);
}

.s3{
background:linear-gradient(120deg,#06b6d4,#0891b2);
}

.s4{
background:linear-gradient(120deg,#f97316,#ea580c);
}


/* CARD */

.card{

background:rgba(255,255,255,0.05);

padding:25px;

border-radius:18px;

margin-top:25px;

box-shadow:0 8px 25px rgba(0,0,0,0.5);

transition:.3s;

}


.card:hover{

transform:translateY(-4px);

}


/* TABLE */

table{

width:100%;

border-collapse:collapse;

margin-top:10px;

}


th,td{

padding:12px;

border-bottom:1px solid rgba(255,255,255,0.1);

font-size:14px;

}


th{

color:#22c55e;

text-align:left;

}


/* BUTTON */

.btn{

padding:10px 18px;

border:none;

border-radius:10px;

background:
linear-gradient(
120deg,
#0ea5e9,
#22c55e
);

color:white;

cursor:pointer;

margin-top:10px;

transition:.3s;

}


.btn:hover{

transform:translateY(-2px);

box-shadow:0 6px 15px rgba(0,0,0,0.6);

}


/* ACTIVITY */

.activity{

font-size:14px;

margin:8px 0;

padding:10px;

background:rgba(255,255,255,0.05);

border-radius:8px;

display:flex;

align-items:center;

gap:10px;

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


<div class="teacher-name">

Welcome, <%=teacher%>

</div>

</div>



<!-- SIDEBAR -->

<div class="sidebar">

<a href="teacherDashboard.jsp">

<i class="fa fa-home"></i>

Dashboard

</a>

<a href="manageCourses.jsp">

<i class="fa fa-book"></i>

Manage Courses

</a>

<a href="students.jsp">

<i class="fa fa-users"></i>

Students

</a>

<a href="uploadContent.jsp">

<i class="fa fa-upload"></i>

Upload Content

</a>

<a href="LogoutServlet">

<i class="fa fa-sign-out"></i>

Logout

</a>

</div>



<!-- CONTENT -->

<div class="content">


<!-- STATS -->

<div class="grid">

<div class="stat s1">

Courses

<br>

<%=totalCourses%>

</div>


<div class="stat s2">

Students

<br>

<%=totalStudents%>

</div>


<div class="stat s3">

Enrollments

<br>

<%=totalEnrollments%>

</div>


<div class="stat s4">

Rating

<br>

4.8 ?

</div>

</div>



<!-- RECENT ENROLLMENTS -->

<div class="card">

<h3>Recent Enrollments</h3>

<table>

<tr>

<th>Email</th>

<th>Course</th>

</tr>


<%

try{

PreparedStatement ps4=con.prepareStatement(
"select email,course from enrollments order by id desc limit 5"
);

ResultSet rs4=ps4.executeQuery();

while(rs4.next()){

%>

<tr>

<td><%=rs4.getString("email")%></td>

<td><%=rs4.getString("course")%></td>

</tr>

<%

}

}
catch(Exception e){

out.println(e);

}

%>

</table>

</div>



<!-- QUICK ACTION -->

<div class="card">

<h3>Quick Actions</h3>

<button class="btn"
onclick="location.href='manageCourses.jsp'">

Add Course

</button>


<button class="btn"
onclick="location.href='students.jsp'">

View Students

</button>


<button class="btn"
onclick="location.href='uploadContent.jsp'">

Upload Content

</button>

</div>



<!-- RECENT ACTIVITY -->

<div class="card">

<h3>Recent Activity</h3>

<%

try{

PreparedStatement ps5=con.prepareStatement(
"select email,course from enrollments order by id desc limit 5"
);

ResultSet rs5=ps5.executeQuery();

boolean found=false;

while(rs5.next()){

found=true;

%>

<div class="activity">

<i class="fa fa-user"></i>

<%=rs5.getString("email")%>

enrolled in

<b>

<%=rs5.getString("course")%>

</b>

</div>

<%

}

if(!found){

%>

<div class="activity">

No activity yet

</div>

<%

}

}
catch(Exception e){

out.println(e);

}

%>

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