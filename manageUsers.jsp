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

%>

<!DOCTYPE html>
<html>

<head>

<title>Manage Users</title>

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
box-shadow:0 5px 20px rgba(0,0,0,0.6);
}

.logo{
font-size:22px;
font-weight:600;
}

.logo i{
color:#22c55e;
margin-right:8px;
}

/* SIDEBAR */

.sidebar{
width:240px;
height:100vh;
position:fixed;
background:rgba(255,255,255,0.05);
padding-top:20px;
}

.sidebar a{
display:block;
padding:15px 25px;
color:#e2e8f0;
text-decoration:none;
transition:.3s;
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

/* CARD */

.card{
background:rgba(255,255,255,0.05);
padding:25px;
border-radius:18px;
box-shadow:0 10px 30px rgba(0,0,0,0.7);
}

/* TABLE */

table{
width:100%;
border-collapse:collapse;
margin-top:20px;
}

th,td{
padding:14px;
border-bottom:1px solid rgba(255,255,255,0.1);
text-align:left;
}

th{
color:#22c55e;
}

/* BUTTONS */

.btn{
padding:8px 14px;
border:none;
border-radius:8px;
cursor:pointer;
color:white;
font-size:14px;
}

.approve{
background:#22c55e;
}

.delete{
background:#ef4444;
}

.btn:hover{
opacity:.85;
}

</style>

</head>

<body>

<!-- NAVBAR -->

<div class="navbar">

<div class="logo">

<i class="fa-solid fa-graduation-cap"></i>

EduSphere Admin

</div>

<div>

<%=admin%>

</div>

</div>



<!-- SIDEBAR -->
       
<div class="sidebar">

<a href="adminDashboard.jsp">

<i class="fa fa-home"></i>

Dashboard

</a>

<a href="Adtudents.jsp">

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

<div class="card">

<h2>

Student & Teacher Approval Panel

</h2>

<table>
<tr>
    <th>ID</th>
    <th>Name</th>
    <th>Email</th>
    <th>Role</th>
    <th>Status</th>
    <th>Action</th>
</tr>

<%

try{

DBCon db=new DBCon();

PreparedStatement ps=db.con.prepareStatement(

"select * from login where role='student' or role='teacher'"

);

ResultSet rs=ps.executeQuery();

while(rs.next()){

%>
<tr>

<td><%=rs.getInt("id")%></td>
<td><%=rs.getString("name")%></td>
<td><%=rs.getString("email")%></td>
<td><%=rs.getString("role")%></td>

<td>
<%=rs.getString("status")%>
</td>

<td>

<%
String status = rs.getString("status");

if("Approved".equalsIgnoreCase(status)){
%>

<a href="DisapproveUserServlet?id=<%=rs.getInt("id")%>">
<button class="btn delete">
Disapprove
</button>
</a>

<%
}else{
%>

<a href="ApproveUserServlet?id=<%=rs.getInt("id")%>">
<button class="btn approve">
Approve
</button>
</a>

<%
}
%>

<a href="DeleteUserServlet?id=<%=rs.getInt("id")%>">
<button class="btn delete">
Delete
</button>
</a>

</td>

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

history.pushState(null,null,location.href);

window.onpopstate=function(){

location.href='login.jsp';

};

</script>

</body>

</html>