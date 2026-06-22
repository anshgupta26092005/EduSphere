```jsp
<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>

<%
    String name = request.getParameter("name");
    String course = request.getParameter("course");
    String phone = request.getParameter("phone");
    String city = request.getParameter("city");

    if (course == null || course.trim().equals("")) {
        response.sendRedirect("courses.jsp");
        return;
    }

    int fee = 2999;
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>EduSphere - Secure Payment</title>

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap"
rel="stylesheet">

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:'Poppins',sans-serif;
}

body{
background:linear-gradient(120deg,#020617,#0f172a,#0ea5e9);
color:white;
min-height:100vh;
}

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
color:#22c55e;
margin-right:8px;
}

.container{
width:480px;
max-width:95%;
margin:60px auto;
padding:45px;
border-radius:20px;
background:rgba(255,255,255,0.05);
border:1px solid rgba(255,255,255,0.15);
box-shadow:0 20px 40px rgba(0,0,0,0.7);
backdrop-filter:blur(15px);
}

.step{
color:#22c55e;
font-size:14px;
font-weight:600;
margin-bottom:5px;
}

h2{
margin-bottom:25px;
font-size:26px;
}

.course-box{
background:rgba(255,255,255,0.08);
padding:15px;
border-radius:12px;
margin-bottom:20px;
font-size:15px;
border:1px solid rgba(255,255,255,0.15);
}

label{
font-size:13px;
color:#cbd5e1;
}

input,select{
width:100%;
height:55px;
margin:8px 0 16px 0;
border-radius:12px;
border:1px solid rgba(255,255,255,0.25);
padding-left:15px;
font-size:15px;
background:#020617;
color:white;
outline:none;
}

input:focus,
select:focus{
border:1px solid #38bdf8;
box-shadow:0 0 0 3px rgba(56,189,248,0.25);
}

.tabs{
display:flex;
gap:10px;
margin-bottom:15px;
}

.tab{
flex:1;
padding:12px;
text-align:center;
border-radius:10px;
cursor:pointer;
background:rgba(255,255,255,0.08);
font-size:14px;
}

.tab.active{
background:linear-gradient(120deg,#0ea5e9,#22c55e);
}

button{
width:100%;
height:60px;
border:none;
border-radius:14px;
font-size:17px;
font-weight:600;
cursor:pointer;
color:white;
background:linear-gradient(120deg,#0ea5e9,#22c55e);
}

.loader{
display:none;
text-align:center;
margin-top:12px;
font-size:14px;
color:#cbd5e1;
}

</style>
</head>

<body>

<div class="navbar">
<i class="fa-solid fa-graduation-cap"></i>
EduSphere Secure Payment
</div>

<div class="container">

<div class="step">Step 2 of 2</div>

<h2>Complete Payment</h2>

<div class="course-box">
<b>Course:</b> <%=course%><br>
<b>Fees:</b> ₹ <%=fee%>
</div>

<form action="PaymentServlet"
      method="post"
      onsubmit="return validateForm()">

<input type="hidden" name="name" value="<%=name%>">
<input type="hidden" name="course" value="<%=course%>">
<input type="hidden" name="phone" value="<%=phone%>">
<input type="hidden" name="city" value="<%=city%>">
<input type="hidden" name="paymentMethod" id="paymentMethod" value="card">

<div class="tabs">
<div class="tab active" onclick="showMethod('card',this)">Card</div>
<div class="tab" onclick="showMethod('upi',this)">UPI</div>
<div class="tab" onclick="showMethod('net',this)">Net Banking</div>
</div>

<!-- CARD -->

<div id="cardBox">

<label>Select Bank</label>

<select name="bank">
<option value="">Select Bank</option>
<option>State Bank of India</option>
<option>HDFC Bank</option>
<option>ICICI Bank</option>
<option>Axis Bank</option>
<option>Kotak Mahindra</option>
</select>

<label>Card Number</label>

<input type="text"
       id="card"
       name="cardNumber"
       maxlength="19"
       placeholder="1234 5678 9012 3456"
       onkeyup="formatCard(this)">

<label>Expiry</label>

<input type="month"
       name="expiry">

<label>CVV</label>

<input type="password"
       name="cvv"
       maxlength="3"
       placeholder="CVV">

</div>

<!-- UPI -->

<div id="upiBox" style="display:none">

<label>UPI ID</label>

<input type="text"
       name="upiId"
       placeholder="example@upi">

</div>

<!-- NET BANKING -->

<div id="netBox" style="display:none">

<label>Select Bank</label>

<select name="netBank">
<option value="">Select Bank</option>
<option>State Bank of India</option>
<option>HDFC Bank</option>
<option>ICICI Bank</option>
<option>Axis Bank</option>
<option>Kotak Mahindra</option>
</select>

</div>

<button type="submit">
Pay ₹<%=fee%>
</button>

<div class="loader" id="loader">
Processing Payment...
</div>

</form>

</div>

<script>

function showMethod(type, element){

document.getElementById("cardBox").style.display="none";
document.getElementById("upiBox").style.display="none";
document.getElementById("netBox").style.display="none";

document.getElementById(type+"Box").style.display="block";

document.getElementById("paymentMethod").value=type;

document.querySelectorAll(".tab").forEach(function(tab){
tab.classList.remove("active");
});

element.classList.add("active");
}

function formatCard(input){

let value=input.value.replace(/\D/g,'');

value=value.substring(0,16);

let formatted=value.match(/.{1,4}/g);

input.value=formatted ? formatted.join(" ") : value;
}

function validateForm(){

let method=document.getElementById("paymentMethod").value;

if(method==="card"){

let card=document.getElementById("card")
.value.replace(/\s/g,'');

let expiry=document.querySelector(
"input[name='expiry']").value;

let cvv=document.querySelector(
"input[name='cvv']").value.trim();

if(card===""){
alert("Enter Card Number");
return false;
}

if(card.length!==16){
alert("Card Number must be 16 digits");
return false;
}

if(expiry===""){
alert("Select Expiry Date");
return false;
}

if(cvv.length!==3){
alert("CVV must be 3 digits");
return false;
}
}

else if(method==="upi"){

let upi=document.querySelector(
"input[name='upiId']").value.trim();

if(upi===""){
alert("Enter UPI ID");
return false;
}

if(!upi.includes("@")){
alert("Invalid UPI ID");
return false;
}
}

else if(method==="net"){

let bank=document.querySelector(
"select[name='netBank']").value;

if(bank===""){
alert("Select Bank");
return false;
}
}

document.getElementById("loader").style.display="block";

return true;
}

</script>

</body>
</html>
```
