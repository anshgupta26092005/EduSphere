<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>

        <meta charset="UTF-8">
        <title>EduSphere</title>

        <link rel="stylesheet"
              href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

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

            }


            /* NAVBAR */

            .navbar{

                background:#020617;

                padding:18px 45px;

                display:flex;

                justify-content:space-between;

                align-items:center;

                box-shadow:0 4px 18px rgba(0,0,0,0.6);

            }


            .logo{

                font-size:26px;

                font-weight:600;

            }


            .logo i{

                color:#22c55e;

                margin-right:8px;

            }


            .menu a{

                color:#e2e8f0;

                margin-left:28px;

                text-decoration:none;

                font-size:15px;

                transition:0.3s;

            }


            .menu a:hover{

                color:#22c55e;

            }


            /* MAIN LAYOUT */

            .main{

                display:flex;

                gap:30px;

                padding:40px;

            }


            /* LEFT PANEL */

            .left{

                width:330px;

                padding:35px;

                border-radius:20px;

                background:rgba(255,255,255,0.05);

                border:1px solid rgba(255,255,255,0.15);

                box-shadow:

                    0 15px 35px rgba(0,0,0,0.6);

                backdrop-filter:blur(15px);

            }


            .left h2{

                margin-bottom:20px;

                font-size:22px;

            }


            .left p{

                color:#cbd5e1;

            }


            /* BUTTON */

            .btn{

                display:block;

                width:100%;

                padding:14px;

                margin-top:15px;

                border:none;

                border-radius:14px;

                cursor:pointer;

                font-size:16px;

                font-weight:600;

                background:

                    linear-gradient(

                    120deg,

                    #0ea5e9,

                    #22c55e

                    );

                color:white;

                text-align:center;

                text-decoration:none;

                transition:0.3s;

            }


            .btn:hover{

                transform:translateY(-2px);

                box-shadow:

                    0 10px 20px rgba(0,0,0,0.5);

            }


            /* RIGHT PANEL */

            .right{

                flex:1;

                padding:40px;

                border-radius:20px;

                background:rgba(255,255,255,0.05);

                border:1px solid rgba(255,255,255,0.15);

                box-shadow:

                    0 15px 35px rgba(0,0,0,0.6);

                backdrop-filter:blur(15px);

            }


            .right h1{

                font-size:32px;

                margin-bottom:15px;

            }


            .right p{

                color:#cbd5e1;

                line-height:1.7;

                font-size:15px;

            }


            /* IMAGE */

            .img{

                text-align:center;

                margin:30px 0;

            }


            .img img{

                width:160px;

                filter:drop-shadow(0 8px 20px rgba(0,0,0,0.5));

            }


            /* LIST */

            .list p{

                margin:10px 0;

                font-size:15px;

            }


            /* RESPONSIVE */

            @media(max-width:900px){

                .main{

                    flex-direction:column;

                }


                .left{

                    width:100%;

                }

            }

        </style>

    </head>

    <body>



        <!-- NAVBAR -->

        <div class="navbar">

            <div class="logo">

                <i class="fa-solid fa-graduation-cap"></i>

                EduSphere

            </div>


            <div class="menu">

                <a href="index.jsp">Home</a>

                <a href="about.jsp">About</a>

                <a href="register.jsp">Registration</a>

                <a href="contact.jsp">Contact Us</a>

            </div>

        </div>



        <!-- MAIN -->

        <div class="main">



            <!-- LEFT CARD -->

            <div class="left">

                <h2>

                    <i class="fa-solid fa-circle-info"></i>

                    Quick Access

                </h2>


                <p>

                    Start your learning journey with EduSphere and upgrade your skills.

                </p>


                <a href="login.jsp" class="btn">

                    <i class="fa-solid fa-right-to-bracket"></i>

                    Login

                </a>


                <a href="register.jsp" class="btn">

                    <i class="fa-solid fa-user-plus"></i>

                    Register

                </a>


                <a href="about.jsp" class="btn">

                    <i class="fa-solid fa-book"></i>

                    About Us

                </a>


            </div>



            <!-- RIGHT CONTENT -->

            <div class="right">

                <h1>

                    Welcome to EduSphere

                </h1>


                <p>

                    In today's fast-changing digital era, education must be flexible and practical. 
                    EduSphere helps students access quality courses, improve technical knowledge 
                    and build strong career skills.

                </p>


                <div class="img">

                    <img src="https://cdn-icons-png.flaticon.com/512/3135/3135755.png">

                </div>


                <p>

                    Our mission is to make education simple, affordable and accessible for everyone.

                </p>


                <div class="list">

                    <p>✔ Learn anytime anywhere</p>

                    <p>✔ Expert designed courses</p>

                    <p>✔ Beginner friendly platform</p>

                    <p>✔ Improve technical skills</p>

                    <p>✔ Career focused learning</p>

                </div>


            </div>


        </div>



    </body>
</html>