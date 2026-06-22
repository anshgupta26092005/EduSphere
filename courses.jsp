<%@ page import="java.sql.*" %>
<%@ page import="DB.DBCon" %>

<!DOCTYPE html>
<html>
<head>

<title>EduSphere Courses</title>

<link rel="stylesheet"
      href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>

body{
    margin:0;
    font-family:Poppins;
    background:linear-gradient(120deg,#020617,#0f172a,#0ea5e9);
    color:white;
}

/* NAVBAR */
.navbar{
    background:#020617;
    padding:18px 40px;
    font-size:22px;
}

/* CONTENT */
.content{
    padding:40px;
}

/* GRID */
.grid{
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(250px,1fr));
    gap:25px;
}

/* CARD */
.card{
    background:rgba(255,255,255,0.05);
    padding:25px;
    border-radius:18px;
    box-shadow:0 10px 30px rgba(0,0,0,0.6);
    transition:.3s;
    text-align:center;
}

.card:hover{
    transform:translateY(-8px) scale(1.02);
}

/* ICON */
.icon{
    font-size:35px;
    margin-bottom:15px;
    background:linear-gradient(135deg,#22c55e,#0ea5e9);
    padding:18px;
    border-radius:50%;
    display:inline-block;
}

/* BUTTON */
button{
    margin-top:12px;
    padding:10px 18px;
    border:none;
    border-radius:10px;
    background:#22c55e;
    color:white;
    cursor:pointer;
    transition:.3s;
}

button:hover{
    background:#16a34a;
}

</style>

</head>

<body>

<div class="navbar">
    EduSphere Courses
</div>

<div class="content">

<h2>Available Courses</h2>

<div class="grid">

<%
    try {

        DBCon db = new DBCon();

        PreparedStatement ps = db.con.prepareStatement(
            "select * from course"
        );

        ResultSet rs = ps.executeQuery();

        boolean found = false;

        while (rs.next()) {

            found = true;

            String course = rs.getString("course_name");
            String icon = "fa-book"; // default

            // ? ICON MAPPING
            if(course.equalsIgnoreCase("Java Programming"))
                icon = "fa-brands fa-java";
            else if(course.equalsIgnoreCase("Web Development"))
                icon = "fa-solid fa-globe";
            else if(course.equalsIgnoreCase("Python Programming"))
                icon = "fa-brands fa-python";
            else if(course.equalsIgnoreCase("Data Structures"))
                icon = "fa-solid fa-database";
            else if(course.equalsIgnoreCase("Machine Learning"))
                icon = "fa-solid fa-brain";
            else if(course.equalsIgnoreCase("C Programming"))
                icon = "fa-solid fa-c";
            else if(course.equalsIgnoreCase("Cyber Security"))
                icon = "fa-solid fa-shield-halved";
            else if(course.equalsIgnoreCase("Android"))
                icon = "fa-brands fa-android";
            else if(course.equalsIgnoreCase("Software Engineering"))
                icon = "fa-solid fa-code";

%>

<div class="card">

    <!-- ICON -->
    <div class="icon">
        <i class="<%=icon%>"></i>
    </div>

    <h3><%=course%></h3>

    <p><%=rs.getString("description")%></p>

    <a href="enroll.jsp?course=<%=course%>">
        <button>Enroll</button>
    </a>

</div>

<%
        }

        if (!found) {
%>

<p>No courses available</p>

<%
        }

    } catch (Exception e) {
        out.println(e);
    }
%>

</div>

</div>

</body>
</html>