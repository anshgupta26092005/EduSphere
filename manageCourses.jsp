<%@ page import="java.sql.*" %>
<%@ page import="DB.DBCon" %>

<%

    String teacher = (String) session.getAttribute("user");

    if (teacher == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    Connection con = null;

    try {

        DBCon db = new DBCon();
        con = db.con;

        /* ADD COURSE */
        if ("POST".equalsIgnoreCase(request.getMethod())) {

            String course = request.getParameter("course");
            String desc = request.getParameter("desc");

            PreparedStatement ps = con.prepareStatement(
                    "insert into course(course_name,description) values(?,?)"
            );

            ps.setString(1, course);
            ps.setString(2, desc);

            ps.executeUpdate();

            response.sendRedirect("manageCourses.jsp?msg=added");
            return;

        }

        /* DELETE COURSE */
        String deleteId = request.getParameter("delete");

        if (deleteId != null) {

            PreparedStatement ps = con.prepareStatement(
                    "delete from course where course_id=?"
            );

            ps.setInt(1, Integer.parseInt(deleteId));

            ps.executeUpdate();

            response.sendRedirect("manageCourses.jsp?msg=deleted");
            return;

        }

    } catch (Exception e) {

        out.println(e);

    }

%>


<!DOCTYPE html>
<html>

    <head>

        <title>EduSphere - Manage Courses</title>

        <style>

            body{
                font-family:Poppins;
                background:#020617;
                color:white;
                margin:0;
            }

            /* NAVBAR */

            .navbar{
                background:#020617;
                padding:18px 40px;
                font-size:22px;
                font-weight:bold;
                border-bottom:1px solid rgba(255,255,255,0.1);
            }

            .navbar span{
                color:#22c55e;
            }

            .container{
                width:850px;
                margin:40px auto;
            }

            .card{
                background:#0f172a;
                padding:25px;
                margin-bottom:20px;
                border-radius:12px;
                box-shadow:0 10px 25px rgba(0,0,0,0.4);
            }

            input,textarea{
                width:100%;
                padding:12px;
                margin:10px 0;
                border-radius:8px;
                border:none;
            }

            button{
                padding:10px 16px;
                border:none;
                border-radius:8px;
                cursor:pointer;
                color:white;
                font-size:14px;
            }

            .add{
                background:#22c55e;
            }

            .delete{
                background:#ef4444;
            }

            table{
                width:100%;
                border-collapse:collapse;
                margin-top:10px;
            }

            th,td{
                padding:12px;
                border-bottom:1px solid rgba(255,255,255,0.1);
                text-align:left;
            }

            th{
                color:#22c55e;
            }

            .msg{
                padding:12px;
                margin-bottom:15px;
                background:#22c55e;
                border-radius:8px;
                text-align:center;
            }

        </style>

    </head>


    <body>


        <!-- TOP HEADER -->

        <div class="navbar">

            Edu<span>Sphere</span>

        </div>



        <div class="container">


            <h2>Manage Courses</h2>


            <%    String msg = request.getParameter("msg");

                if ("added".equals(msg)) {
            %>

            <div class="msg">
                Course Added Successfully ?
            </div>

            <%
                }

                if ("deleted".equals(msg)) {
            %>

            <div class="msg">
                Course Deleted Successfully ?
            </div>

            <%
                }
            %>



            <!-- ADD COURSE -->


            <div class="card">


                <form method="post">


                    <label>Course Name</label>

                    <input type="text" name="course" required>


                    <label>Description</label>

                    <textarea name="desc"></textarea>


                    <button class="add">

                        Add Course

                    </button>


                </form>


            </div>



            <!-- COURSE LIST -->


            <div class="card">


                <table>


                    <tr>

                        <th>Course Name</th>

                        <th>Action</th>

                    </tr>


                    <%
                        try {

                            PreparedStatement ps = con.prepareStatement(
                                    "select * from course"
                            );

                            ResultSet rs = ps.executeQuery();

                            while (rs.next()) {

                    %>


                    <tr>


                        <td>

                            <%=rs.getString("course_name")%>

                        </td>


                        <td>


                            <a href="manageCourses.jsp?delete=<%=rs.getInt("course_id")%>">

                                <button class="delete">

                                    Delete

                                </button>

                            </a>


                        </td>


                    </tr>


                    <%

                            }

                        } catch (Exception e) {

                            out.println(e);

                        }

                    %>


                </table>


            </div>


        </div>


        <script>

            setTimeout(() = > {

            let
            m = document.querySelector(".msg");
                    if (m) {

                m.style.display = "none";

                }

            }
            , 2000);

        </script>


    </body>

</html>