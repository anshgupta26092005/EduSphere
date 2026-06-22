<%@ page import="java.sql.*" %>
<%@ page import="DB.DBCon" %>

<%

    String user = (String) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String course = "Machine Learning";

%>

<!DOCTYPE html>
<html>

    <head>

        <title>Machine Learning Course</title>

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

            /* CODE */

            .code{
                background:#020617;
                color:#38bdf8;
                padding:15px;
                border-radius:8px;
                font-family:monospace;
                overflow-x:auto;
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

            Machine Learning Master Course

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

                            /* pdf path */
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



            <!-- ML TYPES -->


            <div class="card">

                <h2>Types of Machine Learning</h2>

                <div class="topic">Supervised Learning</div>
                <div class="topic">Unsupervised Learning</div>
                <div class="topic">Reinforcement Learning</div>
                <div class="topic">Semi-supervised Learning</div>

            </div>



            <!-- WORKFLOW -->


            <div class="card">

                <h2>ML Workflow</h2>

                <div class="topic">Collect Data</div>
                <div class="topic">Clean Data</div>
                <div class="topic">Train Model</div>
                <div class="topic">Test Model</div>
                <div class="topic">Evaluate Accuracy</div>

            </div>



            <!-- CODE EXAMPLE -->


            <div class="card">

                <h2>Simple Example</h2>

                <div class="code">

                    from sklearn.linear_model import LinearRegression

                    model = LinearRegression()

                    model.fit(x,y)

                </div>

            </div>



            <!-- PROJECTS -->


            <div class="card">

                <h2>Projects</h2>

                <div class="grid">

                    <div class="project">House Price Prediction</div>
                    <div class="project">Spam Detection</div>
                    <div class="project">Student Result Prediction</div>
                    <div class="project">Movie Recommendation</div>
                    <div class="project">Image Classification</div>
                    <div class="project">Customer Segmentation</div>

                </div>

            </div>



            <button class="back"

                    onclick="location.href = 'myCourses.jsp'">

                Back to My Courses

            </button>



        </div>



    </body>

</html>