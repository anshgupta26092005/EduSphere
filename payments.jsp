<%@ page import="java.sql.*" %>
<%@ page import="DB.DBCon" %>

<%

    String admin = (String) session.getAttribute("user");

    if (admin == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    Connection con = null;

    int totalRevenue = 0;
    int totalPayments = 0;

    try {

        DBCon db = new DBCon();
        con = db.con;

        PreparedStatement ps1
                = con.prepareStatement(
                        "select sum(amount) from payments"
                );

        ResultSet rs1 = ps1.executeQuery();

        if (rs1.next()) {
            totalRevenue = rs1.getInt(1);
        }

        PreparedStatement ps2
                = con.prepareStatement(
                        "select count(*) from payments"
                );

        ResultSet rs2 = ps2.executeQuery();

        if (rs2.next()) {
            totalPayments = rs2.getInt(1);
        }

    } catch (Exception e) {

        out.println(e);

    }

%>



<!DOCTYPE html>
<html>

    <head>

        <title>EduSphere Admin</title>

        <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

        <link rel="stylesheet"
              href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;500;600&display=swap" rel="stylesheet">

        <style>

            body{

                margin:0;
                font-family:Poppins;
                background:#020617;
                color:white;

            }



            /* SIDEBAR */

            .sidebar{

                width:250px;
                height:100vh;
                position:fixed;
                background:#020617;
                padding:30px 20px;
                border-right:1px solid #0f172a;

            }



            .logo{

                font-size:24px;
                font-weight:600;
                margin-bottom:40px;
                display:flex;
                align-items:center;
                gap:12px;

            }



            .logo i{

                color:#22c55e;
                font-size:26px;

            }



            .sidebar a{

                display:flex;
                align-items:center;
                gap:12px;

                padding:14px;
                margin-bottom:8px;

                text-decoration:none;
                color:#94a3b8;

                border-radius:10px;

                transition:.25s;

            }



            .sidebar a:hover{

                background:#0f172a;
                color:white;

            }



            /* CONTENT */

            .content{

                margin-left:250px;
                padding:40px 45px;

            }



            /* HEADER */

            .topbar{

                display:flex;
                justify-content:space-between;
                align-items:center;
                margin-bottom:35px;

            }



            .title{

                font-size:26px;
                font-weight:600;

            }



            .admin{

                color:#94a3b8;
                font-size:14px;

            }



            /* STATS */

            .cards{

                display:grid;
                grid-template-columns:repeat(auto-fit,minmax(230px,1fr));
                gap:20px;
                margin-bottom:25px;

            }



            .card{

                background:#020617;

                padding:22px;

                border-radius:14px;

                border:1px solid #0f172a;

                box-shadow:0 10px 30px rgba(0,0,0,.6);

            }



            .card-title{

                color:#94a3b8;
                font-size:14px;

            }



            .card-value{

                font-size:30px;
                margin-top:8px;
                color:#22c55e;
                font-weight:600;

            }



            /* GRID */

            .grid{

                display:grid;
                grid-template-columns:2fr 1fr;
                gap:20px;
                margin-bottom:25px;

            }



            /* TABLE */

            table{

                width:100%;
                border-collapse:collapse;

            }



            th,td{

                padding:13px;

                border-bottom:1px solid #0f172a;

            }



            th{

                color:#22c55e;
                text-align:left;

            }



            tr:hover{

                background:#020617;

            }



            /* CHART HEIGHT */

            #chart{

                height:260px !important;

            }

        </style>

    </head>



    <body>



        <!-- SIDEBAR -->

        <div class="sidebar">


            <div class="logo">

                <i class="fa-solid fa-graduation-cap"></i>

                EduSphere

            </div>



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



            <div class="topbar">

                <div class="title">

                    Dashboard Overview

                </div>



                <div class="admin">

                    Admin :

                    <b><%=admin%></b>

                </div>

            </div>



            <!-- STATS -->

            <div class="cards">



                <div class="card">

                    <div class="card-title">

                        Total Payments

                    </div>



                    <div class="card-value">

                        <%=totalPayments%>

                    </div>

                </div>



                <div class="card">

                    <div class="card-title">

                        Total Revenue

                    </div>



                    <div class="card-value">

                        Rs. <%=totalRevenue%>

                    </div>

                </div>



                <div class="card">

                    <div class="card-title">

                        Avg Payment

                    </div>



                    <div class="card-value">

                        Rs. <%= totalPayments == 0 ? 0 : (totalRevenue / totalPayments)%>

                    </div>

                </div>



                <div class="card">

                    <div class="card-title">

                        System Status

                    </div>



                    <div class="card-value">

                        Active

                    </div>

                </div>



            </div>



            <div class="grid">



                <div class="card">

                    <h3>Revenue Analytics</h3>

                    <canvas id="chart"></canvas>

                </div>



                <div class="card">

                    <h3>Platform Info</h3>

                    <p>Total Payments : <%=totalPayments%></p>

                    <p>Total Revenue : Rs. <%=totalRevenue%></p>

                    <p>Status : Running Smoothly</p>

                </div>



            </div>



            <div class="card">

                <h3>Recent Payments</h3>



                <table>



                    <tr>

                        <th>Email</th>
                        <th>Course</th>
                        <th>Amount</th>
                        <th>Method</th>
                        <th>Date</th>

                    </tr>



                    <%

                        PreparedStatement ps
                                = con.prepareStatement(
                                        "select * from payments order by payment_date desc limit 5"
                                );

                        ResultSet rs = ps.executeQuery();

                        while (rs.next()) {

                    %>



                    <tr>

                        <td><%=rs.getString("email")%></td>

                        <td><%=rs.getString("course")%></td>

                        <td>Rs. <%=rs.getInt("amount")%></td>

                        <td><%=rs.getString("payment_method")%></td>

                        <td><%=rs.getString("payment_date")%></td>

                    </tr>



                    <%

                        }

                    %>



                </table>

            </div>



        </div>



        <script>



            let revenueData = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0];

            <%    PreparedStatement graph
                    = con.prepareStatement(
                            "SELECT MONTH(payment_date) m, SUM(amount) total FROM payments GROUP BY MONTH(payment_date)"
                    );

            ResultSet grs = graph.executeQuery();

            while (grs.next()) {

                int m = grs.getInt("m") - 1;
                int t = grs.getInt("total");

            %>

            revenueData[<%=m%>] =<%=t%>;

            <%

            }

            %>



            new Chart(document.getElementById("chart"), {
                type: 'line',
                data: {
                    labels: ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"],
                    datasets: [{
                            label: "Monthly Revenue",
                            data: revenueData,
                            borderColor: "#22c55e",
                            borderWidth: 3,
                            tension: .4

                        }]

                }

            });

        </script>



    </body>

</html>