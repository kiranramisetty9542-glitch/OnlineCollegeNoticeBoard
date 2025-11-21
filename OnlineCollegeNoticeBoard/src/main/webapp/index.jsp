<!DOCTYPE html>
<html>
<head>
    <title>Online College Notice Board</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #eef2ff;
            margin: 0;
            padding: 0;
        }

        .container {
            width: 70%;
            margin: 40px auto;
            background: white;
            padding: 0;
            border-radius: 12px;
            box-shadow: 0 0 15px rgba(0,0,0,0.2);
            text-align: center;
            overflow: hidden;
        }

        /* College Title */
        .college-title {
            padding: 20px;
            background: white;
        }

        .kmm {
            font-size: 32px;
            font-weight: bold;
            color: blue;
        }

        .dept {
            font-size: 26px;
            font-weight: bold;
            color: red;
        }

        .affiliation {
            font-size: 20px;
            font-weight: bold;
            color: #e6c300; /* Yellow */
        }

        /* Full width image */
        .banner-img {
            width: 100%;
            height: 300px;
            object-fit: cover; 
            border-radius: 0;
        }

        h2 {
            color: #2c3e50;
            margin-top: 20px;
        }

        a.button {
            display: block;
            width: 60%;
            margin: 12px auto;
            padding: 14px;
            background: #4a76f0;
            color: white;
            text-decoration: none;
            font-size: 18px;
            border-radius: 8px;
            transition: 0.3s;
        }

        a.button:hover {
            background: #1b4bd8;
        }
    </style>
</head>
<body>

<div class="container">

    <!-- College Details -->
    <div class="college-title">
        <div class="kmm">K M M</div>
        <div class="dept">INSTITUTE OF POSTGRADUATE STUDIES</div>
        <div class="affiliation">(Affiliated to S.V. University, Tirupati)</div>
    </div>

    <!-- Full width image -->
    <img src="college.jpg" class="banner-img" alt="College Banner">

    <h2>Welcome to Online College Notice Board</h2>

    <!-- Buttons -->
    <a href="admin/admin_register.jsp" class="button">Admin Registration</a>
    <a href="student/student_register.jsp" class="button">Student Registration</a>
    <a href="admin/login.jsp" class="button">Admin Login</a>
    <a href="student/login.jsp" class="button">Student Login</a>
    <a href="notice/view_notice.jsp" class="button">View Notices</a>
    

</div>

</body>
</html>



