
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

    String course = request.getParameter("course");

    if (course == null || course.trim().equals("")) {
        response.sendRedirect("courses.jsp");
        return;
    }

    boolean already = false;

    try {

        DBCon db = new DBCon();

        PreparedStatement ps = db.con.prepareStatement(
                "SELECT * FROM enrollments WHERE email=? AND course=?"
        );

        ps.setString(1, user);
        ps.setString(2, course);

        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            already = true;
        }

        rs.close();
        ps.close();

    } catch (Exception e) {
        out.println("<h3 style='color:red'>" + e.getMessage() + "</h3>");
    }

    if (already) {
        response.sendRedirect("myCourses.jsp?msg=already");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>EduSphere - Enrollment</title>

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
rel="stylesheet">

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Poppins',sans-serif;
}

body{

    min-height:100vh;

    background:
    linear-gradient(
    135deg,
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

    justify-content:space-between;

    box-shadow:0 4px 15px rgba(0,0,0,0.5);
}

.logo{

    font-size:24px;

    font-weight:600;

    color:white;
}

.logo i{

    color:#22c55e;

    margin-right:8px;
}

/* MAIN CARD */

.container{

    width:460px;

    max-width:92%;

    margin:60px auto;

    padding:40px;

    border-radius:24px;

    background:rgba(255,255,255,0.08);

    border:1px solid rgba(255,255,255,0.15);

    backdrop-filter:blur(15px);

    -webkit-backdrop-filter:blur(15px);

    box-shadow:
    0 20px 50px rgba(0,0,0,0.45);
}

/* STEP */

.step{

    text-align:center;

    color:#22c55e;

    font-size:14px;

    font-weight:600;

    letter-spacing:1px;

    margin-bottom:10px;
}

/* TITLE */

h2{

    text-align:center;

    margin-bottom:25px;

    font-size:28px;
}

/* INPUTS */

input{

    width:100%;

    height:58px;

    margin:12px 0;

    padding:0 18px;

    border-radius:14px;

    border:1px solid rgba(255,255,255,0.25);

    background:#020617;

    color:white;

    font-size:15px;

    outline:none;

    transition:0.3s;
}

input::placeholder{
    color:#94a3b8;
}

input:hover{
    border-color:#38bdf8;
}

input:focus{

    border-color:#38bdf8;

    box-shadow:
    0 0 0 3px rgba(56,189,248,0.25);
}

input[readonly]{

    background:rgba(255,255,255,0.08);

    color:#cbd5e1;
}

/* BUTTON */

button{

    width:100%;

    height:60px;

    margin-top:15px;

    border:none;

    border-radius:16px;

    font-size:17px;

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

button:active{
    transform:scale(0.98);
}

/* MOBILE */

@media(max-width:520px){

    .navbar{
        padding:15px 20px;
    }

    .container{

        width:92%;

        padding:25px;

        margin:30px auto;
    }

    h2{
        font-size:22px;
    }

    input,
    button{
        height:54px;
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

</div>

<!-- ENROLLMENT CARD -->

<div class="container">

    <div class="step">
        STEP 1 OF 2
    </div>

    <h2>Course Enrollment</h2>

    <form action="payment.jsp" method="post">

        <input type="text"
               name="name"
               value="<%=user%>"
               readonly>

        <input type="text"
               name="course"
               value="<%=course%>"
               readonly>

        <input type="text"
               id="phone"
               name="phone"
               placeholder="Enter Phone Number"
               maxlength="10"
               pattern="[0-9]{10}"
               title="Enter exactly 10 digits"
               required>

        <input type="text"
               id="city"
               name="city"
               placeholder="Enter City"
               pattern="[A-Za-z ]+"
               title="Only alphabets allowed"
               required>

        <button type="submit">
            Next → Payment
        </button>

    </form>

</div>

<script>

/* PHONE ONLY NUMBERS */

document.getElementById("phone").addEventListener("input", function(){

    this.value = this.value.replace(/[^0-9]/g,'');

});

/* CITY ONLY LETTERS */

document.getElementById("city").addEventListener("input", function(){

    this.value = this.value.replace(/[^a-zA-Z ]/g,'');

});

/* FORM VALIDATION */

document.querySelector("form").addEventListener("submit", function(e){

    let phone = document.getElementById("phone").value.trim();

    let city = document.getElementById("city").value.trim();

    if(phone.length !== 10){

        alert("Phone number must be exactly 10 digits");

        e.preventDefault();

        return false;
    }

    if(!/^[A-Za-z ]+$/.test(city)){

        alert("City must contain only letters");

        e.preventDefault();

        return false;
    }

});

</script>

</body>
</html>

