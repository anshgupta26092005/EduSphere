<%@ page import="java.sql.*" %>
<%@ page import="DB.DBCon" %>

<%

String admin=(String)session.getAttribute("user");

if(admin==null){
response.sendRedirect("login.jsp");
return;
}

Connection con=null;

try{

DBCon db=new DBCon();
con=db.con;

/* DELETE TEACHER */

String delete=request.getParameter("delete");

if(delete!=null){

PreparedStatement ps=con.prepareStatement(
"delete from login where id=? and role='teacher'"
);

ps.setInt(1,Integer.parseInt(delete));

ps.executeUpdate();

response.sendRedirect("teachers.jsp?msg=deleted");
return;

}

}
catch(Exception e){

out.println(e);

}

%>


<!DOCTYPE html>
<html>

    <head>

        <title>EduSphere Admin - Teachers</title>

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
                margin-bottom:25px;
            }

            /* STAT */

            .stat{
                padding:20px;
                border-radius:18px;
                text-align:center;
                font-weight:600;
                box-shadow:0 8px 25px rgba(0,0,0,0.5);
            }

            .s1{ background:#6366f1; }
            .s2{ background:#22c55e; }
            .s3{ background:#06b6d4; }

            .stat h3{
                margin:0;
                font-size:28px;
            }

            /* CARD */

            .card{
                background:rgba(255,255,255,0.05);
                padding:25px;
                border-radius:18px;
                box-shadow:0 8px 25px rgba(0,0,0,0.5);
            }

            /* SEARCH */

            .search{
                width:100%;
                padding:12px;
                border-radius:10px;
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
                border-bottom:1px solid rgba(255,255,255,0.1);
            }

            th{
                color:#22c55e;
                text-align:left;
            }

            /* DELETE BUTTON */

            .delete{
                background:#ef4444;
                border:none;
                padding:8px 14px;
                color:white;
                border-radius:8px;
                cursor:pointer;
            }

            .delete:hover{
                background:#dc2626;
            }

            /* MESSAGE */

            .msg{
                background:#22c55e;
                padding:10px;
                border-radius:8px;
                margin-bottom:15px;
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


            <!-- STATS -->

            <div class="grid">

                <!-- TOTAL TEACHERS -->

                <div class="stat s1">

                    <h3>

                        <%

                        PreparedStatement ps1=con.prepareStatement(
                        "select count(*) from login where role='teacher'"
                        );

                        ResultSet rs1=ps1.executeQuery();

                        if(rs1.next()){

                        out.print(rs1.getInt(1));

                        }

                        %>

                    </h3>

                    Total Teachers

                </div>



                <!-- COURSES UPLOADED -->

                <div class="stat s2">

                    <h3>

                        <%

                        PreparedStatement ps2=con.prepareStatement(
                        "select count(distinct course) from content"
                        );

                        ResultSet rs2=ps2.executeQuery();

                        if(rs2.next()){

                        out.print(rs2.getInt(1));

                        }

                        %>

                    </h3>

                    Courses Uploaded

                </div>



                <!-- TOTAL PAYMENT -->

                <div class="stat s3">

                    <h3>

                        <%

                        PreparedStatement ps3=con.prepareStatement(
                        "select sum(amount) from payments"
                        );

                        ResultSet rs3=ps3.executeQuery();

                        if(rs3.next()){

                        int total=rs3.getInt(1);

                        if(rs3.wasNull()){

                        total=0;

                        }

                        out.print("Rs. " + total);

                        }

                        %>

                    </h3>

                    Total Payment

                </div>


            </div>



            <!-- TEACHER LIST -->

            <div class="card">

                <h2>Teachers List</h2>


                <%

                String msg=request.getParameter("msg");

                if("deleted".equals(msg)){

                %>

                <div class="msg">

                    Teacher Deleted Successfully

                </div>

                <%

                }

                %>


                <input type="text"
                       placeholder="Search teacher..."
                       class="search"
                       onkeyup="searchTeacher(this.value)">



                <table id="teacherTable">

                    <tr>

                        <th>Name</th>
                        <th>Email</th>
                        <th>Action</th>

                    </tr>


                    <%

                    PreparedStatement ps=con.prepareStatement(
                    "select id,name,email from login where role='teacher'"
                    );

                    ResultSet rs=ps.executeQuery();

                    boolean found=false;

                    while(rs.next()){

                    found=true;

                    %>


                    <tr>

                        <td><%=rs.getString("name")%></td>

                        <td><%=rs.getString("email")%></td>

                        <td>

                            <a href="teachers.jsp?delete=<%=rs.getInt("id")%>">

                                <button class="delete">

                                    Delete

                                </button>

                            </a>

                        </td>

                    </tr>


                    <%

                    }

                    if(!found){

                    %>

                    <tr>

                        <td colspan="3">

                            No Teachers Found

                        </td>

                    </tr>

                    <%

                    }

                    %>


                </table>


            </div>


        </div>



        <script>

                    function searchTeacher(value){

                    let rows = document.querySelectorAll("#teacherTable tr");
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