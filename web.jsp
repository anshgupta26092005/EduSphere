<%@ page import="java.sql.*" %>
<%@ page import="DB.DBCon" %>

<%

    String user = (String) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String course = "Web Development";

%>


<!DOCTYPE html>
<html>

    <head>

        <title>Web Development Course</title>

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

            .header{
                background:#020617;
                padding:30px;
                font-size:28px;
                font-weight:600;
                box-shadow:0 4px 15px rgba(0,0,0,0.6);
            }

            .container{
                max-width:1100px;
                margin:auto;
                padding:40px;
            }

            .card{
                background:rgba(255,255,255,0.05);
                padding:30px;
                margin-bottom:25px;
                border-radius:18px;
                border:1px solid rgba(255,255,255,0.15);
                box-shadow:0 10px 30px rgba(0,0,0,0.6);
            }

            .lecture{
                background:rgba(255,255,255,0.08);
                padding:18px;
                margin-top:15px;
                border-radius:12px;
                transition:.3s;
            }

            .lecture:hover{
                transform:translateY(-3px);
            }

            button{
                margin-top:8px;
                margin-right:8px;
                padding:10px 18px;
                border:none;
                border-radius:10px;
                cursor:pointer;
                font-size:14px;
                color:white;
            }

            .video{
                background:#0ea5e9;
            }

            .view{
                background:#6366f1;
            }

            .download{
                background:#22c55e;
            }

            .topic{
                background:rgba(255,255,255,0.08);
                padding:18px;
                border-radius:12px;
                margin-bottom:15px;
            }

            .grid{
                display:grid;
                grid-template-columns:repeat(auto-fit,minmax(260px,1fr));
                gap:20px;
            }

            .project{
                background:rgba(255,255,255,0.08);
                padding:15px;
                border-radius:10px;
            }

            .back{
                margin-top:20px;
                padding:12px 25px;
                background:linear-gradient(120deg,#0ea5e9,#22c55e);
                border:none;
                border-radius:12px;
                cursor:pointer;
            }

            .back:hover{
                transform:translateY(-2px);
            }

        </style>

    </head>


    <body>


        <div class="header">

            Web Development Master Course

        </div>



        <div class="container">


            <!-- LECTURES -->

            <div class="card">

                <h2>Course Lectures</h2>


                <%    try {

                        DBCon db = new DBCon();

                        PreparedStatement ps = db.con.prepareStatement(
                                "select * from content where course=?"
                        );

                        ps.setString(1, course);

                        ResultSet rs = ps.executeQuery();

                        boolean found = false;

                        int count = 1;

                        while (rs.next()) {

                            found = true;

                            String pdf = rs.getString("pdf");

                            String fullPdf = "";

                            if (pdf != null && !pdf.trim().isEmpty()) {

                                fullPdf = request.getContextPath() + "/" + pdf;

                            }

                %>


                <div class="lecture">

                    <h3>

                        Lecture <%=count++%> :

                        <%=rs.getString("title")%>

                    </h3>


                    <p>

                        <%=rs.getString("description")%>

                    </p>


                    <%

                        String video = rs.getString("video");

                        if (video != null && !video.trim().isEmpty()) {

                    %>

                    <a href="<%=video%>" target="_blank">

                        <button class="video">

                            Watch Video

                        </button>

                    </a>

                    <%

                        }

                    %>


                    <%    if (fullPdf != "") {

                    %>

                    <a href="<%=fullPdf%>" target="_blank">

                        <button class="view">

                            View PDF

                        </button>

                    </a>

                    <%

                        }

                    %>


                </div>


                <%    }

                    if (!found) {

                %>

                <p>No lectures uploaded yet.</p>

                <%        }

                    } catch (Exception e) {

                        out.println(e);

                    }

                %>


            </div>



            <!-- CORE TOPICS -->

            <div class="card">

                <h2>Frontend Topics</h2>

                <div class="topic">HTML Structure</div>
                <div class="topic">CSS Styling</div>
                <div class="topic">Flexbox</div>
                <div class="topic">Grid Layout</div>
                <div class="topic">Responsive Design</div>

            </div>



            <div class="card">

                <h2>JavaScript Topics</h2>

                <div class="topic">Variables</div>
                <div class="topic">Functions</div>
                <div class="topic">Events</div>
                <div class="topic">DOM Manipulation</div>
                <div class="topic">Form Validation</div>

            </div>



            <div class="card">

                <h2>Projects</h2>

                <div class="grid">

                    <div class="project">Portfolio Website</div>
                    <div class="project">Student Form</div>
                    <div class="project">Login System</div>
                    <div class="project">E-commerce UI</div>
                    <div class="project">Blog Website</div>
                    <div class="project">Course Website</div>

                </div>

            </div>



            <button class="back"

                    onclick="location.href = 'myCourses.jsp'">

                Back to My Courses

            </button>



        </div>



    </body>

</html>