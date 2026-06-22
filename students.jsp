<%@ page import="java.sql.*" %>
<%@ page import="DB.DBCon" %>

<%

String teacher=(String)session.getAttribute("user");

if(teacher==null){
response.sendRedirect("login.jsp");
return;
}

Connection con=null;

%>

<!DOCTYPE html>
<html>

    <head>

        <title>EduSphere Students</title>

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
                background:rgba(2,6,23,0.9);
                padding:18px 40px;
                display:flex;
                justify-content:space-between;
                align-items:center;
                box-shadow:0 4px 20px rgba(0,0,0,0.6);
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
                box-shadow:0 8px 25px rgba(0,0,0,0.5);
            }


            /* TABLE */

            table{
                width:100%;
                border-collapse:collapse;
                margin-top:15px;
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


            /* SEARCH */

            .search{
                width:100%;
                padding:10px;
                border-radius:8px;
                border:none;
                margin-bottom:15px;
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

                <%=teacher%>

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


            <div class="card">

                <h2>Students List</h2>


                <input type="text"
                       placeholder="Search student..."
                       class="search"
                       onkeyup="searchStudent(this.value)">



                <table id="studentTable">


                    <tr>

                        <th>Email</th>

                        <th>Course</th>

                        <th>Phone</th>

                        <th>City</th>

                    </tr>


                    <%

                    try{

                    DBCon db=new DBCon();

                    PreparedStatement ps=db.con.prepareStatement(

                    "select * from enrollments order by id desc"

                    );

                    ResultSet rs=ps.executeQuery();

                    boolean found=false;

                    while(rs.next()){

                    found=true;

                    %>


                    <tr>

                        <td>

                            <%=rs.getString("email")%>

                        </td>


                        <td>

                            <%=rs.getString("course")%>

                        </td>


                        <td>

                            <%=rs.getString("phone")%>

                        </td>


                        <td>

                            <%=rs.getString("city")%>

                        </td>


                    </tr>


                    <%

                    }

                    if(!found){

                    %>

                    <tr>

                        <td colspan="4">

                            No students found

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

                    function searchStudent(value){

                    let rows = document.querySelectorAll("#studentTable tr");
                            value = value.toLowerCase();
                            rows.forEach((row, i) = > {

                            if (i == 0)return;
                                    let text = row.innerText.toLowerCase();
                                    row.style.display = text.includes(value)?"":"none";
                                    });
                            }

        </script>


    </body>

</html>