<%@ page import="java.sql.*" %>
<%@ page import="DB.DBCon" %>

<%

    String user = (String) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String course = "Data Structures";

%>

<!DOCTYPE html>
<html>

    <head>

        <title>Data Structures Course</title>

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

            /* HEADER */

            .header{
                background:#020617;
                padding:30px;
                font-size:28px;
                font-weight:600;
                box-shadow:0 4px 15px rgba(0,0,0,0.6);
            }

            /* CONTAINER */

            .container{
                max-width:1100px;
                margin:auto;
                padding:40px;
            }

            /* CARD */

            .card{
                background:rgba(255,255,255,0.05);
                padding:30px;
                margin-bottom:25px;
                border-radius:18px;
                border:1px solid rgba(255,255,255,0.15);
                box-shadow:0 10px 30px rgba(0,0,0,0.6);
            }

            /* LECTURE */

            .lecture{
                background:rgba(255,255,255,0.08);
                padding:18px;
                margin-top:15px;
                border-radius:12px;
                transition:0.3s;
            }

            .lecture:hover{
                transform:translateY(-3px);
            }

            /* BUTTONS */

            button{
                margin-top:8px;
                margin-right:8px;
                padding:10px 18px;
                border:none;
                border-radius:10px;
                cursor:pointer;
                font-size:14px;
                color:white;
                transition:0.3s;
            }

            .video{
                background:#0ea5e9;
            }

            .video:hover{
                background:#0284c7;
            }

            .view{
                background:#6366f1;
            }

            .view:hover{
                background:#4f46e5;
            }

            .download{
                background:#22c55e;
            }

            .download:hover{
                background:#16a34a;
            }

            /* TOPIC */

            .topic{
                background:rgba(255,255,255,0.08);
                padding:18px;
                border-radius:12px;
                margin-bottom:15px;
            }

            /* GRID */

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

            /* BACK */

            .back{
                margin-top:20px;
                padding:12px 25px;
                background:linear-gradient(120deg,#0ea5e9,#22c55e);
                border:none;
                border-radius:12px;
                cursor:pointer;
                font-size:15px;
            }

            .back:hover{
                transform:translateY(-2px);
            }

        </style>

    </head>


    <body>


        <div class="header">

            Data Structures & Algorithms

        </div>



        <div class="container">


            <!-- LECTURES FROM DATABASE -->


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

                            String video = rs.getString("video");

                            String fullPdf = "";

                            if (pdf != null && !pdf.trim().equals("")) {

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

                        if (video != null && !video.trim().equals("")) {

                    %>

                    <a href="<%=video%>" target="_blank">

                        <button class="video">

                            Watch Video

                        </button>

                    </a>

                    <%

                        }

                    %>



                    <%    if (!fullPdf.equals("")) {

                    %>

                    <a href="<%=fullPdf%>" target="_blank">

                        <button class="view">

                            View PDF

                        </button>

                    </a>


                    <a href="<%=fullPdf%>" download>

                        <button class="download">

                            Download PDF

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

                <h2>Core Topics</h2>

                <div class="topic">Arrays</div>
                <div class="topic">Linked List</div>
                <div class="topic">Stack</div>
                <div class="topic">Queue</div>
                <div class="topic">Trees</div>
                <div class="topic">Graphs</div>

            </div>



            <!-- ALGORITHMS -->


            <div class="card">

                <h2>Algorithms</h2>

                <div class="topic">Searching Algorithms</div>
                <div class="topic">Sorting Algorithms</div>
                <div class="topic">Recursion</div>
                <div class="topic">Divide and Conquer</div>
                <div class="topic">Greedy Algorithms</div>

            </div>



            <!-- PROJECTS -->


            <div class="card">

                <h2>Projects</h2>

                <div class="grid">

                    <div class="project">Student Record using Linked List</div>
                    <div class="project">Stack Calculator</div>
                    <div class="project">Queue Simulation</div>
                    <div class="project">Binary Search Tree</div>
                    <div class="project">Sorting Visualizer</div>
                    <div class="project">Graph Traversal</div>

                </div>

            </div>



            <button class="back"

                    onclick="location.href = 'myCourses.jsp'">

                Back to My Courses

            </button>



        </div>



    </body>

</html>