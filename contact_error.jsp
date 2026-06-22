<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>

        <title>Error | EduSphere</title>

        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;500;600&display=swap" rel="stylesheet">

        <style>

            *{
                margin:0;
                padding:0;
                box-sizing:border-box;
                font-family:'Poppins',sans-serif;
            }

            /* NAVBAR */

            .navbar{
                background:#0f172a;
                padding:15px 40px;
                display:flex;
                justify-content:space-between;
                align-items:center;
            }

            .logo{
                color:white;
                font-size:22px;
                font-weight:600;
            }

            .menu a{
                color:white;
                text-decoration:none;
                margin-left:25px;
                font-size:15px;
                transition:.3s;
            }

            .menu a:hover{
                color:#38bdf8;
            }

            /* ERROR BOX */

            .container{
                height:80vh;
                display:flex;
                justify-content:center;
                align-items:center;
                background:#f1f5f9;
            }

            .card{
                background:white;
                padding:50px;
                border-radius:14px;
                text-align:center;
                box-shadow:0 8px 25px rgba(0,0,0,.08);
                width:420px;
            }

            .icon{
                font-size:55px;
                margin-bottom:15px;
            }

            h2{
                color:#dc2626;
                margin-bottom:10px;
            }

            p{
                color:#475569;
                margin-bottom:25px;
                font-size:15px;
            }

            /* BUTTON */

            .btn{
                display:inline-block;
                padding:12px 22px;
                background:#0f172a;
                color:white;
                border-radius:8px;
                text-decoration:none;
                margin:6px;
                transition:.3s;
            }

            .btn:hover{
                background:#1e293b;
            }

            /* FOOTER */

            .footer{
                background:#0f172a;
                color:white;
                text-align:center;
                padding:14px;
                font-size:14px;
            }

        </style>

    </head>

    <body>

        <!-- NAVBAR -->

        <div class="navbar">

            <div class="logo">
                EduSphere
            </div>

            <div class="menu">

                <a href="index.jsp">Home</a>
                <a href="courses.jsp">Courses</a>
                <a href="about.jsp">About</a>
                <a href="contact.jsp">Contact</a>

            </div>

        </div>


        <!-- ERROR MESSAGE -->

        <div class="container">

            <div class="card">

                <div class="icon">
                    ❌
                </div>

                <h2>Message Not Sent</h2>

                <p>
                    Something went wrong while sending your message.  
                    Please try again.
                </p>

                <a href="contact.jsp" class="btn">
                    Try Again
                </a>

                <a href="index.jsp" class="btn">
                    Go Home
                </a>

            </div>

        </div>


        <!-- FOOTER -->

        <div class="footer">

            © 2026 EduSphere | All Rights Reserved

        </div>

    </body>
</html>