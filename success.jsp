<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>

<%
    String course = request.getParameter("course");
%>

<!DOCTYPE html>
<html>

    <head>

        <title>EduSphere - Success</title>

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

                padding:18px 40px;

                display:flex;

                align-items:center;

                font-size:22px;

                font-weight:600;

                box-shadow:0 4px 15px rgba(0,0,0,0.6);

            }


            .navbar i{

                margin-right:8px;

                color:#22c55e;

            }


            /* CARD */

            .container{

                width:460px;

                margin:90px auto;

                padding:45px;

                border-radius:22px;

                text-align:center;

                background:rgba(255,255,255,0.05);

                border:1px solid rgba(255,255,255,0.15);

                box-shadow:

                    0 20px 45px rgba(0,0,0,0.7);

                backdrop-filter:blur(12px);

                animation:fadeIn .5s ease;

            }


            /* ANIMATION */

            @keyframes fadeIn{

                from{

                    opacity:0;

                    transform:translateY(30px);

                }

                to{

                    opacity:1;

                    transform:translateY(0);

                }

            }


            /* ICON */

            .success-icon{

                font-size:70px;

                color:#22c55e;

                margin-bottom:12px;

                text-shadow:

                    0 0 20px rgba(34,197,94,0.5);

            }


            /* TEXT */

            h2{

                margin-bottom:10px;

                font-size:28px;

            }


            p{

                color:#cbd5e1;

                font-size:15px;

                margin:8px 0;

            }


            /* BUTTON */

            .btn{

                display:block;

                width:100%;

                margin-top:15px;

                padding:14px;

                border:none;

                border-radius:14px;

                font-size:16px;

                font-weight:600;

                cursor:pointer;

                text-decoration:none;

                transition:0.3s;

            }


            /* PRIMARY */

            .primary{

                background:

                    linear-gradient(
                    120deg,
                    #0ea5e9,
                    #22c55e
                    );

                color:white;

            }


            .primary:hover{

                transform:translateY(-2px);

                box-shadow:

                    0 8px 20px rgba(0,0,0,0.6);

            }


            /* SECONDARY */

            .secondary{

                background:rgba(255,255,255,0.08);

                color:white;

                border:1px solid rgba(255,255,255,0.15);

            }


            .secondary:hover{

                background:rgba(255,255,255,0.15);

            }


            /* MOBILE */

            @media(max-width:520px){

                .container{

                    width:90%;

                    padding:35px;

                }

            }

        </style>

    </head>


    <body>



        <div class="navbar">

            <i class="fa-solid fa-graduation-cap"></i>

            EduSphere

        </div>



        <div class="container">


            <div class="success-icon">

                <i class="fa-solid fa-circle-check"></i>

            </div>


            <h2>

                Payment Successful 🎉

            </h2>


            <p>

                You are now enrolled in

            </p>


            <p>

                <b><%=course%></b>

            </p>


            <p>

                Your learning journey begins now 🚀

            </p>



            <a href="myCourses.jsp"

               class="btn primary">

                Go to My Courses

            </a>



            <a href="studentDashboard.jsp"

               class="btn secondary">

                Go to Dashboard

            </a>


        </div>



    </body>

</html>