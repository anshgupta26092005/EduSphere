<%@ page import="java.sql.*" %>
<%@ page import="DB.DBCon" %>

<%

response.setHeader("Cache-Control",
"no-cache,no-store,must-revalidate");

response.setHeader("Pragma","no-cache");

response.setDateHeader("Expires",0);

String admin=(String)session.getAttribute("user");

String role=(String)session.getAttribute("role");

if(admin==null || role==null){

response.sendRedirect("login.jsp");

return;

}

if(!role.equals("admin")){

response.sendRedirect("login.jsp");

return;

}

int totalCourses=0;
int totalStudents=0;
int totalTeachers=0;
int totalEnrollments=0;
int totalPayments=0;

try {

DBCon db=new DBCon();

/* COURSES */

PreparedStatement ps1=db.con.prepareStatement(
"select count(*) from course"
);

ResultSet rs1=ps1.executeQuery();

if(rs1.next()){

totalCourses=rs1.getInt(1);

}

/* STUDENTS */

PreparedStatement ps2=db.con.prepareStatement(
"select count(distinct email) from enrollments"
);

ResultSet rs2=ps2.executeQuery();

if(rs2.next()){

totalStudents=rs2.getInt(1);

}

/* TEACHERS */

PreparedStatement ps3=db.con.prepareStatement(
"select count(*) from login where role='teacher'"
);

ResultSet rs3=ps3.executeQuery();

if(rs3.next()){

totalTeachers=rs3.getInt(1);

}

/* ENROLLMENTS */

PreparedStatement ps4=db.con.prepareStatement(
"select count(*) from enrollments"
);

ResultSet rs4=ps4.executeQuery();

if(rs4.next()){

totalEnrollments=rs4.getInt(1);

}

/* PAYMENTS */

PreparedStatement ps5=db.con.prepareStatement(
"select count(*) from payments"
);

ResultSet rs5=ps5.executeQuery();

if(rs5.next()){

totalPayments=rs5.getInt(1);

}

}
catch(Exception e){

out.println(e);

}

%>

<!DOCTYPE html>
<html>

<head>

<title>EduSphere Admin</title>

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap"
rel="stylesheet">

<style>

body{
margin:0;
font-family:'Poppins',sans-serif;
background:linear-gradient(135deg,#020617,#0f172a,#0ea5e9);
color:white;
}

/* NAVBAR */

.navbar{
padding:18px 40px;
display:flex;
justify-content:space-between;
align-items:center;
background:#020617;
font-size:22px;
font-weight:600;
box-shadow:0 5px 20px rgba(0,0,0,0.6);
}

.logo{
display:flex;
align-items:center;
gap:10px;
}

.logo i{
color:#22c55e;
font-size:26px;
}

/* SIDEBAR */

.sidebar{
width:240px;
height:100vh;
position:fixed;
background:rgba(255,255,255,0.05);
border-right:1px solid rgba(255,255,255,0.1);
padding-top:20px;
}

.sidebar a{
display:block;
padding:15px 25px;
color:#e2e8f0;
text-decoration:none;
transition:.3s;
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
margin-left:240px;
padding:40px;
}

/* GRID */

.grid{
display:grid;
grid-template-columns:repeat(auto-fit,minmax(220px,1fr));
gap:20px;
}

/* STATS */

.stat{
padding:25px;
border-radius:20px;
text-align:center;
font-size:18px;
font-weight:600;
box-shadow:0 15px 35px rgba(0,0,0,0.7);
}

.s1{ background:#6366f1; }
.s2{ background:#22c55e; }
.s3{ background:#06b6d4; }
.s4{ background:#f59e0b; }
.s5{ background:#ef4444; }

/* CARD */

.card{
margin-top:25px;
padding:25px;
border-radius:18px;
background:rgba(255,255,255,0.05);
border:1px solid rgba(255,255,255,0.15);
box-shadow:0 10px 30px rgba(0,0,0,0.7);
}

/* BUTTON */

.btn{
padding:14px;
margin:8px;
border:none;
border-radius:12px;
background:linear-gradient(120deg,#0ea5e9,#22c55e);
color:white;
cursor:pointer;
font-size:15px;
width:190px;
transition:.3s;
}

.btn:hover{
transform:translateY(-2px);
}

/* FLEX */

.flex{
display:flex;
flex-wrap:wrap;
gap:15px;
}

/* TABLE */

table{
width:100%;
margin-top:15px;
border-collapse:collapse;
}

th,td{
padding:12px;
border-bottom:1px solid rgba(255,255,255,0.1);
}

th{
color:#22c55e;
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

<span>

Welcome, <%=admin%>

</span>

</div>



<!-- SIDEBAR -->

<div class="sidebar">

<a href="adminDashboard.jsp">

<i class="fa fa-home"></i>

Dashboard

</a>

<a href="Adstudents.jsp">

<i class="fa fa-users"></i>

Students

</a>

<a href="teachers.jsp">

<i class="fa fa-chalkboard-teacher"></i>

Teachers

</a>

<a href="manageUsers.jsp">

<i class="fa fa-users-cog"></i>

Manage Users

</a>

<a href="enrollments.jsp">

<i class="fa fa-list"></i>

Enrollments

</a>

<a href="payments.jsp">

<i class="fa fa-credit-card"></i>

Payments

</a>

<a href="LogoutServlet">

<i class="fa fa-sign-out"></i>

Logout

</a>

</div>



<!-- CONTENT -->

<div class="content">


<h2>EduSphere Progress</h2>


<div class="grid">

<div class="stat s1">

Courses

<br><br>

<%=totalCourses%>

</div>


<div class="stat s2">

Students

<br><br>

<%=totalStudents%>

</div>


<div class="stat s3">

Teachers

<br><br>

<%=totalTeachers%>

</div>


<div class="stat s4">

Enrollments

<br><br>

<%=totalEnrollments%>

</div>


<div class="stat s5">

Payments

<br><br>

<%=totalPayments%>

</div>

</div>



<!-- MANAGEMENT PANEL -->

<div class="card">

<h3>Management Panel</h3>

<div class="flex">

<button class="btn"
onclick="location.href='Adminstudents.jsp'">

View Students

</button>


<button class="btn"
onclick="location.href='teachers.jsp'">

View Teachers

</button>


<button class="btn"
onclick="location.href='manageUsers.jsp'">

Manage Users

</button>


<button class="btn"
onclick="location.href='enrollments.jsp'">

View Enrollments

</button>


<button class="btn"
onclick="location.href='payments.jsp'">

View Payments

</button>


<button class="btn"
onclick="location.href='manageCourses.jsp'">

View Courses

</button>

</div>

</div>



<!-- RECENT ENROLLMENTS -->

<div class="card">

<h3>Recent Enrollments</h3>

<table>

<tr>

<th>Email</th>

<th>Course</th>

<th>City</th>

</tr>

<%

try{

DBCon db=new DBCon();

PreparedStatement ps=db.con.prepareStatement(

"select email,course,city from enrollments order by id desc limit 10"

);

ResultSet rs=ps.executeQuery();

while(rs.next()){

%>

<tr>

<td><%=rs.getString("email")%></td>

<td><%=rs.getString("course")%></td>

<td><%=rs.getString("city")%></td>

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