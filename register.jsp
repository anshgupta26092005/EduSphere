<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>

        <meta charset="UTF-8">
        <title>EduSphere - Register</title>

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

                min-height:100vh;

            }



            /* NAVBAR */

            .navbar{

                display:flex;

                align-items:center;

                padding:18px 45px;

                background:#020617;

                box-shadow:0 4px 15px rgba(0,0,0,0.6);

            }



            .logo{

                color:white;

                font-size:26px;

                font-weight:600;

            }



            .logo i{

                margin-right:8px;

                color:#22c55e;

            }



            /* FORM CARD */

            .container{

                width:460px;

                margin:60px auto;

                padding:50px;

                border-radius:20px;

                background:rgba(255,255,255,0.05);

                border:1px solid rgba(255,255,255,0.15);

                box-shadow:

                    0 20px 40px rgba(0,0,0,0.6);

            }



            /* TITLE */

            h2{

                text-align:center;

                margin-bottom:30px;

                color:white;

                font-size:26px;

            }



            /* INPUT GROUP */

            .input-group{

                position:relative;

                margin-bottom:25px;

            }



            /* ICON */

            .input-group i{

                position:absolute;

                top:50%;

                left:20px;

                transform:translateY(-50%);

                color:#cbd5e1;

                font-size:18px;

            }



            /* INPUT SIZE FIX */

            input,
            select{

                width:100%;

                height:65px;              /* BIG HEIGHT */

                padding-left:60px;        /* icon space */

                border-radius:16px;

                border:1px solid rgba(255,255,255,0.25);

                background:#020617;

                color:white;

                font-size:17px;

                box-sizing:border-box;

                outline:none;

                transition:0.3s;

            }



            /* dropdown options visible */

            select option{

                background:white;

                color:black;

            }



            /* focus effect */

            input:focus,
            select:focus{

                border:1px solid #38bdf8;

                box-shadow:

                    0 0 0 3px rgba(56,189,248,0.25);

            }



            /* BUTTON */

            button{

                width:100%;

                height:60px;

                border:none;

                border-radius:16px;

                font-size:18px;

                font-weight:600;

                cursor:pointer;

                color:white;

                background:

                    linear-gradient(

                    120deg,

                    #0ea5e9,

                    #22c55e

                    );

                transition:0.3s;

            }



            button:hover{

                transform:translateY(-2px);

                box-shadow:

                    0 10px 25px rgba(0,0,0,0.5);

            }



            /* LOGIN TEXT */

            .login-link{

                text-align:center;

                margin-top:25px;

                color:#e2e8f0;

                font-size:15px;

            }



            .login-link a{

                color:#22c55e;

                font-weight:600;

                text-decoration:none;

            }



            .login-link a:hover{

                color:#38bdf8;

            }



            /* MESSAGE */

            .success{

                background:#14532d;

                color:#bbf7d0;

                padding:12px;

                border-radius:10px;

                text-align:center;

                margin-bottom:20px;

                font-size:15px;

            }



            .error{

                background:#7f1d1d;

                color:#fecaca;

                padding:12px;

                border-radius:10px;

                text-align:center;

                margin-bottom:20px;

                font-size:15px;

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



        <!-- NAVBAR -->

        <div class="navbar">

            <div class="logo">

                <a href="index.jsp"
                   style="color:white;text-decoration:none;">

                    <i class="fa-solid fa-graduation-cap"></i>

                    EduSphere

                </a>

            </div>

        </div>



        <!-- FORM -->

        <div class="container">

            <h2>Create Account</h2>



            <%

            String msg=request.getParameter("msg");

            if("success".equals(msg)){

            %>

            <p class="success">

                Registration successful ✔

            </p>

            <%

            }

            if("error".equals(msg)){

            %>

            <p class="error">

                Registration failed ✖

            </p>

            <%

            }

            %>



            <form action="RegisterServlet" method="post">



                <!-- ROLE -->

                <div class="input-group">

                    <i class="fa fa-user-tag"></i>

                    <select name="role" required onchange="toggleCourse(this.value)">

                        <option value="">Select Role</option>

                        <option value="student">Student</option>

                        <option value="teacher">Teacher</option>
                    </select>

                </div>



                <!-- NAME -->

                <div class="input-group">

                    <i class="fa fa-user"></i>

                    <input
                        type="text"
                        name="name"
                        placeholder="Full Name"
                        required>

                </div>



                <!-- EMAIL -->

                <div class="input-group">

                    <i class="fa fa-envelope"></i>

                    <input
                        type="email"
                        name="email"
                        placeholder="Email Address"
                        required>

                </div>



                <!-- PASSWORD -->

                <div class="input-group">

                    <i class="fa fa-lock"></i>

                    <input
                        type="password"
                        name="password"
                        placeholder="Password"
                        required>

                </div>



                <!-- CONFIRM PASSWORD -->

                <div class="input-group">

                    <i class="fa fa-lock"></i>

                    <input
                        type="password"
                        name="confirmPassword"
                        placeholder="Confirm Password"
                        required>

                </div>







                <button type="submit">

                    Register

                </button>

            </form>



            <div class="login-link">

                Already have account?

                <a href="login.jsp">

                    Login

                </a>

            </div>



        </div>



        <script>

            function toggleCourse(role) {

                var courseBox = document.getElementById("courseBox");

                var courseSelect = document.getElementById("courseSelect");

                if (role == "student") {

                    courseBox.style.display = "block";

                    courseSelect.required = true;

                }

                else {

                    courseBox.style.display = "none";

                    courseSelect.required = false;

                }

            }

        </script>



    </body>
</html>