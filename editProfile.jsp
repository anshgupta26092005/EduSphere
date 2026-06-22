<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>
<%@ page import="DB.DBCon" %>

<%

    String user = (String) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String phone = "";
    String city = "";

    try {

        DBCon db = new DBCon();

        PreparedStatement ps = db.con.prepareStatement(
                "select phone,city from enrollments where email=? limit 1"
        );

        ps.setString(1, user);

        ResultSet rs = ps.executeQuery();

        if (rs.next()) {

            phone = rs.getString("phone");
            city = rs.getString("city");

        }

    } catch (Exception e) {
        out.println(e);
    }

%>


<!DOCTYPE html>

<html>

    <head>

        <title>Edit Profile</title>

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


            /* CARD */

            .container{

                width:460px;

                margin:90px auto;

                padding:45px;

                border-radius:20px;

                background:rgba(255,255,255,0.05);

                border:1px solid rgba(255,255,255,0.15);

                box-shadow:

                    0 20px 40px rgba(0,0,0,0.7);

                backdrop-filter:blur(12px);

            }


            /* TITLE */

            h2{

                margin-top:0;

                margin-bottom:25px;

                font-size:26px;

            }


            /* LABEL */

            label{

                font-size:14px;

                color:#cbd5e1;

            }


            /* INPUT */

            input{

                width:100%;

                height:55px;

                margin:8px 0 18px 0;

                padding-left:15px;

                border-radius:12px;

                border:1px solid rgba(255,255,255,0.25);

                background:#020617;

                color:white;

                font-size:15px;

                outline:none;

                transition:0.3s;

            }


            /* readonly */

            input[readonly]{

                background:rgba(255,255,255,0.08);

                color:#cbd5e1;

            }


            /* focus */

            input:focus{

                border:1px solid #38bdf8;

                box-shadow:

                    0 0 0 3px rgba(56,189,248,0.25);

            }


            /* BUTTON */

            button{

                width:100%;

                height:55px;

                border:none;

                border-radius:14px;

                font-size:16px;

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

                    0 8px 20px rgba(0,0,0,0.6);

            }


            /* BACK LINK */

            .back{

                display:block;

                margin-top:15px;

                text-align:center;

                color:#cbd5e1;

                text-decoration:none;

                font-size:14px;

            }


            .back:hover{

                color:#22c55e;

            }

        </style>

    </head>


    <body>


        <div class="container">

            <h2>

                Edit Profile

            </h2>


            <form action="UpdateProfileServlet" method="post">


                <label>Email</label>

                <input type="text"

                       value="<%=user%>"

                       readonly>


                <label>Phone</label>

                <input type="text"

                       name="phone"

                       value="<%=phone%>"

                       required>


                <label>City</label>

                <input type="text"

                       name="city"

                       value="<%=city%>"

                       required>


                <button>

                    Update Profile

                </button>


            </form>


            <a href="profile.jsp"

               class="back">

                ← Back to Profile

            </a>


        </div>


    </body>

</html>