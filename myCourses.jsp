<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>
<%@ page import="DB.DBCon" %>

<%

    String user = (String) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

%>

<!DOCTYPE html>
<html>

    <head>

        <title>My Courses</title>

        <link rel="stylesheet"
              href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">

        <style>

            body{
                margin:0;
                font-family:'Poppins',sans-serif;
                background:linear-gradient(120deg,#020617,#0f172a,#0ea5e9);
                color:white;
            }

            /* NAVBAR */

            .navbar{
                background:#020617;
                padding:18px 40px;
                font-size:22px;
                font-weight:600;
                box-shadow:0 4px 15px rgba(0,0,0,0.6);
            }

            /* SIDEBAR */

            .sidebar{
                width:230px;
                height:100vh;
                background:rgba(255,255,255,0.05);
                border-right:1px solid rgba(255,255,255,0.1);
                position:fixed;
                padding-top:25px;
                backdrop-filter:blur(10px);
            }

            .sidebar a{
                display:block;
                color:#e2e8f0;
                padding:15px 25px;
                text-decoration:none;
                font-size:15px;
                transition:0.3s;
            }

            .sidebar a:hover{
                background:rgba(255,255,255,0.08);
                color:#22c55e;
            }

            /* CONTENT */

            .content{
                margin-left:230px;
                padding:40px;
            }

            /* GRID */

            .grid{
                display:grid;
                grid-template-columns:repeat(auto-fit,minmax(260px,1fr));
                gap:22px;
            }

            /* CARD */

            .card{
                padding:25px;
                border-radius:18px;
                background:rgba(255,255,255,0.05);
                border:1px solid rgba(255,255,255,0.15);
                box-shadow:0 15px 35px rgba(0,0,0,0.6);
                transition:0.3s;
            }

            .card:hover{
                transform:translateY(-5px);
            }

            /* BUTTON */

            .btn{
                margin-top:12px;
                padding:12px 18px;
                border:none;
                border-radius:12px;
                background:linear-gradient(120deg,#0ea5e9,#22c55e);
                color:white;
                cursor:pointer;
                font-size:15px;
                transition:0.3s;
            }

            .btn:hover{
                transform:translateY(-2px);
                box-shadow:0 8px 20px rgba(0,0,0,0.6);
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


        <div class="navbar">
            EduSphere
        </div>



        <div class="sidebar">

            <a href="studentDashboard.jsp">
                <i class="fa fa-home"></i>
                Dashboard
            </a>

            <a href="courses.jsp">
                <i class="fa fa-book"></i>
                Courses
            </a>

            <a href="profile.jsp">
                <i class="fa fa-user"></i>
                Profile
            </a>

            <a href="LogoutServlet">
                <i class="fa fa-sign-out"></i>
                Logout
            </a>

        </div>



        <div class="content">

            <h2>My Enrolled Courses</h2>


            <div class="grid">


                <%    try {

                        DBCon db = new DBCon();

                        PreparedStatement ps = db.con.prepareStatement(
                                "select * from enrollments where email=?"
                        );

                        ps.setString(1, user);

                        ResultSet rs = ps.executeQuery();

                        boolean found = false;

                        while (rs.next()) {

                            found = true;

                            String course = rs.getString("course");

                            /* manual page mapping */
                            String pageUrl = "#";

                            if (course.equalsIgnoreCase("Java Programming")) {
                                pageUrl = "java.jsp";
                            } else if (course.equalsIgnoreCase("Web Development")) {
                                pageUrl = "web.jsp";
                            } else if (course.equalsIgnoreCase("Python Programming")) {
                                pageUrl = "python.jsp";
                            } else if (course.equalsIgnoreCase("Machine Learning")) {
                                pageUrl = "ml.jsp";
                            } else if (course.equalsIgnoreCase("Data Structures")) {
                                pageUrl = "ds.jsp";
                            } else if (course.equalsIgnoreCase("Database Management")) {
                                pageUrl = "db.jsp";
                            } else if (course.equalsIgnoreCase("Android App Development")) {
                                pageUrl = "android.jsp";
                            } else if (course.equalsIgnoreCase("Software Engineering")) {
                                pageUrl = "se.jsp";
                            } else if (course.equalsIgnoreCase("C Programming")) {
                                pageUrl = "c.jsp";
                            } else if (course.equalsIgnoreCase("Cyber Security")) {
                                pageUrl = "cyber.jsp";
                            }

                %>


                <div class="card">

                    <h3><%=course%></h3>

                    <p>Continue your learning journey 🚀</p>

                    <button class="btn"
                            onclick="location.href = '<%=pageUrl%>'">

                        Start Course

                    </button>

                </div>


                <%

                    }

                    if (!found) {

                %>


                <div class="card">

                    <h3>No course enrolled yet</h3>

                    <p>Start learning today 📚</p>

                    <button class="btn"
                            onclick="location.href = 'courses.jsp'">

                        Browse Courses

                    </button>

                </div>


                <%        }

                    } catch (Exception e) {

                        out.println(e);

                    }

                %>


            </div>

        </div>


    </body>

</html>