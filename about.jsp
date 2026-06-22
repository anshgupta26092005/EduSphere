<!DOCTYPE html>
<html>

    <head>

        <title>About EduSphere</title>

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

                line-height:1.7;

            }


            /* HEADER */

            .header{

                padding:50px 20px;

                text-align:center;

                font-size:36px;

                font-weight:600;

                background:#020617;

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

                border:1px solid rgba(255,255,255,0.15);

                padding:35px;

                margin-bottom:30px;

                border-radius:20px;

                box-shadow:

                    0 15px 35px rgba(0,0,0,0.6);

                backdrop-filter:blur(10px);

            }


            /* IMAGE */

            .img{

                width:100%;

                height:260px;

                object-fit:cover;

                border-radius:14px;

                margin-bottom:18px;

            }


            /* TITLE */

            h2{

                margin-top:0;

                margin-bottom:12px;

                font-size:26px;

            }


            /* TEXT */

            p{

                color:#cbd5e1;

                font-size:15px;

            }


            /* GRID */

            .grid{

                display:grid;

                grid-template-columns:repeat(auto-fit,minmax(260px,1fr));

                gap:18px;

            }


            /* FEATURE */

            .feature{

                background:rgba(255,255,255,0.08);

                padding:20px;

                border-radius:14px;

                border:1px solid rgba(255,255,255,0.15);

                transition:0.3s;

            }


            .feature:hover{

                transform:translateY(-4px);

            }


            /* LIST */

            ul{

                color:#cbd5e1;

                padding-left:20px;

            }


            /* BUTTON */

            button{

                margin-top:25px;

                padding:14px 26px;

                border:none;

                background:

                    linear-gradient(
                    120deg,
                    #0ea5e9,
                    #22c55e
                    );

                color:white;

                border-radius:14px;

                cursor:pointer;

                font-size:15px;

                transition:0.3s;

            }


            button:hover{

                transform:translateY(-2px);

                box-shadow:

                    0 8px 20px rgba(0,0,0,0.6);

            }


            /* RESPONSIVE */

            @media(max-width:700px){

                .container{

                    padding:25px;

                }

            }

        </style>

    </head>


    <body>



        <div class="header">

            About EduSphere

        </div>



        <div class="container">


            <div class="card">

                <img class="img"

                     src="https://images.unsplash.com/photo-1522202176988-66273c2fd55f">


                <h2>Who We Are</h2>


                <p>

                    EduSphere is an online learning platform designed to help students gain practical
                    knowledge in programming, technology and modern skills.

                    Our platform focuses on structured learning paths,
                    real-world projects and easy-to-understand concepts.

                    Education should not feel complicated.
                    Learning should feel natural.

                </p>


            </div>



            <div class="card">

                <img class="img"

                     src="https://images.unsplash.com/photo-1509062522246-3755977927d7">


                <h2>Our Mission</h2>


                <p>

                    Our mission is to make quality education accessible to everyone.

                    We aim to simplify complex topics and build strong technical skills.

                    Students should learn concepts that are useful in real careers.

                </p>


            </div>



            <div class="card">

                <img class="img"

                     src="https://images.unsplash.com/photo-1454165804606-c3d57bc86b40">


                <h2>Our Vision</h2>


                <p>

                    Our vision is to create a global learning community where students continuously grow.

                    Knowledge can transform opportunities and open new paths.

                    EduSphere encourages curiosity and practical learning.

                </p>


            </div>



            <div class="card">

                <h2>Why Choose EduSphere</h2>


                <div class="grid">


                    <div class="feature">

                        <h4>Structured Courses</h4>

                        <p>

                            Step-by-step learning path for beginners.

                        </p>

                    </div>


                    <div class="feature">

                        <h4>Practical Projects</h4>

                        <p>

                            Real world problem solving experience.

                        </p>

                    </div>


                    <div class="feature">

                        <h4>Simple Explanations</h4>

                        <p>

                            Easy to understand concepts.

                        </p>

                    </div>


                    <div class="feature">

                        <h4>Career Focused</h4>

                        <p>

                            Designed for job preparation.

                        </p>

                    </div>


                    <div class="feature">

                        <h4>Multiple Technologies</h4>

                        <p>

                            Java, Python, ML, Web and more.

                        </p>

                    </div>


                    <div class="feature">

                        <h4>Flexible Learning</h4>

                        <p>

                            Learn anytime, anywhere.

                        </p>

                    </div>


                </div>


            </div>



            <div class="card">

                <img class="img"

                     src="https://images.unsplash.com/photo-1519389950473-47ba0277781c">


                <h2>Our Story</h2>


                <p>

                    EduSphere started with one goal ? make technical learning easier.

                    Many students struggle because concepts are not explained clearly.

                    We focus on clarity, simplicity and practical understanding.

                </p>


            </div>



            <div class="card">

                <img class="img"

                     src="https://images.unsplash.com/photo-1498050108023-c5249f4df085">


                <h2>Core Values</h2>


                <ul>

                    <li>Quality Education</li>

                    <li>Student First</li>

                    <li>Continuous Improvement</li>

                    <li>Practical Knowledge</li>

                    <li>Innovation</li>

                    <li>Integrity</li>

                </ul>


            </div>



            <div class="card">

                <img class="img"

                     src="https://images.unsplash.com/photo-1486312338219-ce68d2c6f44d">


                <h2>Future Goals</h2>


                <p>

                    EduSphere aims to expand into AI learning, coding labs, certifications and global collaboration.

                    We continue improving learning experience every day.

                </p>


            </div>



            <button onclick="location.href = 'index.jsp'">

                Back to Dashboard

            </button>



        </div>



    </body>

</html>