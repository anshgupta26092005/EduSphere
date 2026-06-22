<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>
<%@ page import="DB.DBCon" %>

<%
String teacher=(String)session.getAttribute("user");

if(teacher==null){
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>

    <head>

        <title>Upload Course Content</title>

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
                font-size:18px;
                box-shadow:0 4px 15px rgba(0,0,0,0.6);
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
                max-width:550px;
                background:rgba(255,255,255,0.05);
                padding:30px;
                border-radius:18px;
                box-shadow:0 10px 30px rgba(0,0,0,0.5);
            }

            /* INPUT */

            label{
                font-size:14px;
            }

            input,select,textarea{
                width:100%;
                margin-top:6px;
                margin-bottom:18px;
                padding:12px;
                border:none;
                border-radius:10px;
                background:#020617;
                color:white;
                border:1px solid rgba(255,255,255,0.2);
            }

            textarea{
                height:90px;
                resize:none;
            }

            /* BUTTON */

            button{
                width:100%;
                padding:14px;
                border:none;
                border-radius:12px;
                background:linear-gradient(120deg,#0ea5e9,#22c55e);
                color:white;
                font-size:15px;
                cursor:pointer;
            }

            button:hover{
                transform:translateY(-2px);
            }

            /* SUCCESS */

            .msg{
                background:#22c55e;
                padding:10px;
                border-radius:8px;
                margin-bottom:15px;
            }

        </style>

    </head>


    <body>


        <div class="navbar">

            Upload Course Content

        </div>



        <div class="sidebar">

            <a href="teacherDashboard.jsp">

                Dashboard

            </a>

            <a href="manageCourses.jsp">

                Manage Courses

            </a>

            <a href="students.jsp">

                Students

            </a>

            <a href="uploadContent.jsp">

                Upload Content

            </a>

            <a href="LogoutServlet">

                Logout

            </a>

        </div>



        <div class="content">


            <div class="card">


                <h2>

                    Upload Lecture

                </h2>


                <%

                String msg=request.getParameter("msg");

                if("success".equals(msg)){

                %>

                <div class="msg">

                    Content uploaded successfully

                </div>

                <%

                }

                %>


                <form action="UploadContentServlet"
                      method="post"
                      enctype="multipart/form-data">

                   <label>Course</label>

<select name="course" required>

<option value="">-- Select Course --</option>

<%
try{

    DBCon db = new DBCon();

    PreparedStatement ps =
    db.con.prepareStatement(
        "select course_name from course order by course_name"
    );

    ResultSet rs = ps.executeQuery();

    while(rs.next()){
%>

<option value="<%=rs.getString("course_name")%>">
    <%=rs.getString("course_name")%>
</option>

<%
    }

}catch(Exception e){

    out.println("<option>Error Loading Courses</option>");

}
%>

</select>

                    <label>Title</label>
                    <input type="text" name="title" required>

                    <label>Video Link</label>
                    <input type="text" name="video">

                    <label>Upload PDF</label>
                    <input type="file" name="pdf" required>

                    <label>Description</label>
                    <textarea name="description"></textarea>

                    <button>Upload Content</button>

                </form>


            </div>


        </div>


    </body>

</html>