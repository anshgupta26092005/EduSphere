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

    /* student info */
    String phone = "";
    String city = "";

    try {

        DBCon db = new DBCon();

        PreparedStatement ps1 = db.con.prepareStatement(
                "select phone,city from enrollments where email=? limit 1"
        );

        ps1.setString(1, user);

        ResultSet rs1 = ps1.executeQuery();

        if (rs1.next()) {

            phone = rs1.getString("phone");
            city = rs1.getString("city");

        }

    } catch (Exception e) {
        out.println(e);
    }

%>


<!DOCTYPE html>

<html>

    <head>

        <title>Profile</title>

        <link rel="stylesheet"
              href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">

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

                grid-template-columns:1fr 1fr;

                gap:25px;

            }


            /* CARD */

            .card{

                padding:30px;

                border-radius:20px;

                background:rgba(255,255,255,0.05);

                border:1px solid rgba(255,255,255,0.15);

                box-shadow:

                    0 15px 35px rgba(0,0,0,0.6);

            }


            /* PROFILE ICON */

            .profile-icon{

                font-size:75px;

                color:#22c55e;

                margin-bottom:15px;

            }


            /* INFO */

            .info{

                margin:12px 0;

                font-size:15px;

                color:#cbd5e1;

            }


            .label{

                font-weight:600;

                color:white;

            }


            /* COURSE BOX */

            .course{

                background:rgba(255,255,255,0.08);

                padding:14px;

                border-radius:12px;

                margin-bottom:12px;

                display:flex;

                justify-content:space-between;

                align-items:center;

                border:1px solid rgba(255,255,255,0.15);

            }


            /* BUTTON */

            .btn{

                background:

                    linear-gradient(
                    120deg,
                    #0ea5e9,
                    #22c55e
                    );

                border:none;

                padding:10px 16px;

                color:white;

                border-radius:10px;

                cursor:pointer;

                font-size:14px;

                transition:0.3s;

            }


            .btn:hover{

                transform:translateY(-2px);

                box-shadow:

                    0 8px 18px rgba(0,0,0,0.6);

            }


            /* EDIT BUTTON */

            .edit-btn{

                margin-top:15px;

                display:inline-block;

            }


            /* RESPONSIVE */

            @media(max-width:900px){

                .grid{

                    grid-template-columns:1fr;

                }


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


            <a href="myCourses.jsp">

                <i class="fa fa-list"></i>

                My Courses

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


            <h2>

                Student Profile

            </h2>



            <div class="grid">



                <!-- PROFILE CARD -->


                <div class="card">


                    <div class="profile-icon">

                        <i class="fa fa-user-circle"></i>

                    </div>


                    <div class="info">

                        <span class="label">Email :</span>

                        <%=user%>

                    </div>


                    <div class="info">

                        <span class="label">Phone :</span>

                        <%=phone%>

                    </div>


                    <div class="info">

                        <span class="label">City :</span>

                        <%=city%>

                    </div>


                    <a href="editProfile.jsp"

                       class="btn edit-btn">

                        <i class="fa fa-edit"></i>

                        Edit Profile

                    </a>


                </div>



                <!-- COURSES -->


                <div class="card">


                    <h3>

                        Enrolled Courses

                    </h3>



                    <%

                        try {

                            DBCon db = new DBCon();

                            PreparedStatement ps2 = db.con.prepareStatement(
                                    "select course from enrollments where email=?"
                            );

                            ps2.setString(1, user);

                            ResultSet rs2 = ps2.executeQuery();

                            boolean found = false;

                            while (rs2.next()) {

                                found = true;

                                String course = rs2.getString("course");

                                String pageUrl = "courses.jsp";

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
                                } else if (course.equalsIgnoreCase("Cyber Security")) {
                                    pageUrl = "cyber.jsp";
                                } else if (course.equalsIgnoreCase("Android Development")) {
                                    pageUrl = "android.jsp";
                                } else if (course.equalsIgnoreCase("Software Engineering")) {
                                    pageUrl = "se.jsp";
                                }

                    %>


                    <div class="course">


                        <span>

                            <%=course%>

                        </span>


                        <button class="btn"

                                onclick="location.href = '<%=pageUrl%>'">

                            Open

                        </button>


                    </div>


                    <%

                        }

                        if (!found) {

                    %>


                    <p>

                        No course enrolled yet 📚

                    </p>


                    <%        }

                        } catch (Exception e) {

                            out.println(e);

                        }

                    %>



                </div>



            </div>



        </div>



    </body>

</html>