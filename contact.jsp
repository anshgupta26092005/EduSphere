<!DOCTYPE html>
<html>
    <head>

        <title>Contact Us - EduSphere</title>

        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">

        <!-- ICON LIBRARY -->
        <link rel="stylesheet"
              href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

        <style>

            *{
                margin:0;
                padding:0;
                box-sizing:border-box;
                font-family:'Poppins',sans-serif;
            }

            /* NAVBAR */

            .navbar{
                background:#020617;
                padding:16px 50px;
                display:flex;
                justify-content:space-between;
                align-items:center;
                position:sticky;
                top:0;
                box-shadow:0 2px 10px rgba(0,0,0,.2);
            }

            .logo{
                color:#38bdf8;
                font-size:24px;
                font-weight:600;
            }

            .menu a{
                color:white;
                text-decoration:none;
                margin-left:30px;
                font-size:15px;
                position:relative;
            }

            .menu a:hover{
                color:#38bdf8;
            }

            /* HERO */

            .hero{
                height:260px;
                background:linear-gradient(rgba(2,6,23,.85),rgba(2,6,23,.85)),
                    url("https://images.unsplash.com/photo-1551434678-e076c223a692");
                background-size:cover;
                background-position:center;
                display:flex;
                flex-direction:column;
                justify-content:center;
                align-items:center;
                color:white;
            }

            .hero h1{
                font-size:38px;
            }

            /* MAIN */

            .container{
                width:85%;
                margin:auto;
                margin-top:-70px;
                display:flex;
                gap:30px;
            }

            /* INFO CARD */

            .info{
                width:40%;
                background:white;
                padding:35px;
                border-radius:14px;
                box-shadow:0 10px 30px rgba(0,0,0,.08);
            }

            .info h2{
                margin-bottom:20px;
                color:#020617;
            }

            .info-item{
                display:flex;
                align-items:center;
                margin:15px 0;
                color:#334155;
                font-size:15px;
            }

            .icon{
                color:#0ea5e9;
                font-size:18px;
                margin-right:12px;
            }

            /* FORM */

            .form-box{
                width:60%;
                background:white;
                padding:40px;
                border-radius:14px;
                box-shadow:0 10px 30px rgba(0,0,0,.08);
            }

            .form-box h2{
                margin-bottom:20px;
            }

            input,textarea,select{
                width:100%;
                padding:14px;
                margin:12px 0;
                border-radius:10px;
                border:1px solid #e2e8f0;
                background:#f8fafc;
                font-size:14px;
            }

            input:focus,textarea:focus,select:focus{
                border-color:#38bdf8;
                background:white;
                outline:none;
            }

            button{
                width:100%;
                padding:15px;
                background:linear-gradient(135deg,#0ea5e9,#2563eb);
                color:white;
                border:none;
                border-radius:10px;
                font-size:16px;
                cursor:pointer;
                transition:.3s;
            }

            button:hover{
                transform:scale(1.02);
            }

            /* FOOTER */

            .footer{
                margin-top:70px;
                background:#020617;
                color:white;
                text-align:center;
                padding:18px;
            }

            /* MOBILE */

            @media(max-width:900px){

                .container{
                    flex-direction:column;
                }

                .info,.form-box{
                    width:100%;
                }

                .hero h1{
                    font-size:28px;
                }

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

        <!-- HERO -->

        <div class="hero">

            <h1>Contact EduSphere</h1>

        </div>


        <!-- CONTACT -->

        <div class="container">

            <!-- LEFT INFO -->

            <div class="info">

                <h2>Get in Touch</h2>

                <div class="info-item">

                    <i class="fa-solid fa-location-dot icon"></i>

                    Lucknow, India

                </div>

                <div class="info-item">

                    <i class="fa-solid fa-phone icon"></i>

                    +91 8756864663

                </div>

                <div class="info-item">

                    <i class="fa-solid fa-envelope icon"></i>

                    edusphere@gmail.com

                </div>

                <div class="info-item">

                    <i class="fa-solid fa-clock icon"></i>

                    Mon - Sat (9am - 7pm)

                </div>

            </div>


            <!-- FORM -->

            <div class="form-box">

                <h2>Send Message</h2>

                <form action="ContactServlet" method="post">

                    <input type="text"
                           name="name"
                           placeholder="Full Name"
                           required>


                    <input type="email"
                           name="email"
                           placeholder="Email Address"
                           required>


                    <input type="text"
                           name="phone"
                           placeholder="Phone Number">


                    <select name="subject" required>

                        <option value="">

                            Select Subject

                        </option>

                        <option value="General Query">

                            General Query

                        </option>

                        <option value="Admission">

                            Admission

                        </option>

                        <option value="Course Details">

                            Course Details

                        </option>

                        <option value="Complaint">

                            Complaint

                        </option>

                        <option value="Other">

                            Other

                        </option>

                    </select>


                    <textarea
                        name="message"
                        rows="5"
                        placeholder="Write your message..."></textarea>


                    <button type="submit">

                        Send Message

                    </button>

                </form>

            </div>

        </div>


        <!-- FOOTER -->

        <div class="footer">

            © 2026 EduSphere | All Rights Reserved

        </div>

    </body>

</html>