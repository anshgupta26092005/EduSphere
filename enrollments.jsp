<%@ page import="java.sql.*" %>
<%@ page import="DB.DBCon" %>

<%

    String admin = (String) session.getAttribute("user");

    if (admin == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    Connection con = null;
    int totalPaid = 0;

    try {

        DBCon db = new DBCon();
        con = db.con;

        /* total paid */
        PreparedStatement ps1 = con.prepareStatement(
                "select count(*) from enrollments where status='paid'"
        );

        ResultSet rs1 = ps1.executeQuery();

        if (rs1.next()) {
            totalPaid = rs1.getInt(1);
        }

    } catch (Exception e) {
        out.println(e);
    }

%>



<!DOCTYPE html>
<html>

    <head>

        <title>EduSphere Enrollments</title>

        <link rel="stylesheet"
              href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">

        <style>

            /* BODY */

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
                display:flex;
                justify-content:space-between;
                align-items:center;
                box-shadow:0 5px 20px rgba(0,0,0,0.6);
            }

            /* LOGO */

            .logo{
                display:flex;
                align-items:center;
                gap:10px;
                font-size:22px;
                font-weight:600;
            }

            .logo i{
                color:#22c55e;
                font-size:24px;
            }


            /* SIDEBAR */

            .sidebar{
                width:230px;
                height:100vh;
                position:fixed;
                background:rgba(255,255,255,0.05);
                padding-top:20px;
                border-right:1px solid rgba(255,255,255,0.08);
            }

            .sidebar a{
                display:block;
                padding:14px 20px;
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
                margin-left:230px;
                padding:40px;
            }


            /* STAT */

            .stat{
                background:linear-gradient(120deg,#22c55e,#16a34a);
                padding:18px;
                border-radius:12px;
                font-size:18px;
                font-weight:600;
                margin-bottom:20px;
                box-shadow:0 10px 25px rgba(0,0,0,0.6);
            }


            /* CARD */

            .card{
                background:rgba(255,255,255,0.05);
                padding:25px;
                border-radius:16px;
                box-shadow:0 10px 35px rgba(0,0,0,0.6);
            }


            /* SEARCH */

            .search{
                width:100%;
                padding:12px;
                border-radius:8px;
                border:none;
                margin-bottom:15px;
                background:#020617;
                color:white;
            }


            /* TABLE */

            table{
                width:100%;
                border-collapse:collapse;
            }

            th,td{
                padding:12px;
                border-bottom:1px solid rgba(255,255,255,0.08);
                font-size:14px;
            }

            th{
                color:#22c55e;
                text-align:left;
            }

            tr:hover{
                background:rgba(255,255,255,0.05);
            }


            /* STATUS BADGE */

            .badge{
                background:#22c55e;
                padding:5px 12px;
                border-radius:20px;
                font-size:12px;
                font-weight:600;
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

                <i class="fa fa-user"></i>

                <%=admin%>

            </div>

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


            <div class="stat">

                Total Paid Enrollments : <%=totalPaid%>

            </div>



            <div class="card">

                <h2>Paid Students</h2>


                <input type="text"

                       placeholder="Search email, course or city..."

                       class="search"

                       onkeyup="searchData(this.value)">



                <table id="table">

                    <tr>

                        <th>Email</th>
                        <th>Course</th>
                        <th>Phone</th>
                        <th>City</th>
                        <th>Status</th>

                    </tr>



                    <%

                        try {

                            PreparedStatement ps = con.prepareStatement(
                                    "select email,course,phone,city,status "
                                    + "from enrollments "
                                    + "where status='paid' "
                                    + "order by id desc"
                            );

                            ResultSet rs = ps.executeQuery();

                            boolean found = false;

                            while (rs.next()) {

                                found = true;

                    %>


                    <tr>

                        <td><%=rs.getString("email")%></td>

                        <td><%=rs.getString("course")%></td>

                        <td><%=rs.getString("phone")%></td>

                        <td><%=rs.getString("city")%></td>

                        <td>

                            <span class="badge">

                                <%=rs.getString("status")%>

                            </span>

                        </td>

                    </tr>


                    <%

                        }

                        if (!found) {

                    %>

                    <tr>

                        <td colspan="5">

                            No Paid Enrollment Found

                        </td>

                    </tr>

                    <%        }

                        } catch (Exception e) {

                            out.println(e);

                        }

                    %>



                </table>


            </div>



        </div>



        <script>

                    function searchData(value){

                    let rows = document.querySelectorAll("#table tr");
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