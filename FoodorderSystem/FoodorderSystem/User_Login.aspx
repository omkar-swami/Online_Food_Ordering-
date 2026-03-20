<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="User_Login.aspx.cs" Inherits="FoodorderSystem.User_Login" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>UserLogin</title>
    
  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
   <style>


    /* ---------- Body ---------- */
    body {
      background: linear-gradient(135deg, #ffecd2, #fcb69f);
      
    }
    .my_box
    {
        height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    /* ---------- Card ---------- */
    .login-card {
      background: #fff;
      border-radius: 20px;
      box-shadow: 0 25px 50px rgba(0,0,0,0.15);
      overflow: hidden;
      display: flex;
      max-width: 900px;
      width: 100%;
      height: 600px;
    }

    /* ---------- Left Side ---------- */
    .login-left {
      background: linear-gradient(135deg, #ff9c00, #ff6a00);
      color: white;
      flex: 1;
      display: flex;
      flex-direction: column;
      justify-content: center;
      align-items: center;
      text-align: center;
      padding: 60px 30px;
    }

    .login-left h2 {
      font-size: 28px;
      font-weight: 700;
      margin-bottom: 15px;
    }

    .login-left p {
      font-size: 15px;
      max-width: 280px;
      line-height: 1.6;
    }

    /* ---------- Right Side ---------- */
    .login-right {
      flex: 1;
      padding: 50px 40px;
      display: flex;
      flex-direction: column;
      justify-content: center;
    }

    /* Logo */
    .form-logo {
      width: 90px;
      display: block;
      margin: 0 auto 20px auto;
    }

    .login-right h1 {
      text-align: center;
      font-weight: 700;
      margin-bottom: 10px;
      background: linear-gradient(90deg, #ff9c00, #ff6a00);
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
    }

    .description {
      text-align: center;
      color: #666;
      font-size: 14px;
      margin-bottom: 30px;
    }

    /* ---------- Form ---------- */
    .form-control {
      border-radius: 12px;
      padding: 14px 20px;
      border: 1px solid #ddd;
      transition: all 0.3s ease;
    }

    .form-control:focus {
      border-color: #ff9c00;
      box-shadow: 0 0 12px rgba(255,156,0,0.25);
    }

    .login-btn {
      background: linear-gradient(90deg, #ff9c00, #ff6a00);
      border: none;
      padding: 14px;
      color: white;
      font-weight: 700;
      border-radius: 12px;
      font-size: 16px;
      margin-top: 10px;
      transition: 0.3s;
    }

    .login-btn:hover {
      transform: translateY(-2px);
      box-shadow: 0 6px 18px rgba(255,156,0,0.4);
    }

    .toggle-password {
      position: absolute;
      right: 15px;
      top: 12px;
      background: none;
      border: none;
      font-size: 14px;
      color: #ff6a00;
      cursor: pointer;
    }

    .signup-text {
      margin-top: 20px;
      font-size: 14px;
      text-align: center;
      color: #666;
    }

    .signup-text a {
      color: #ff6a00;
      font-weight: 600;
      text-decoration: none;
    }

    .signup-text a:hover {
      text-decoration: underline;
    }

    /* ---------- Responsive ---------- */
    @media (max-width: 768px) {
      .login-card {
        flex-direction: column;
      }
      .login-left {
        display: none;
      }
    }
    .mylogo{
        box-shadow: 2px 2px 5px orange;
        border-radius: 50%;
        height: 120px;
        width: 120px;
        transition: 1s;
    }
    .mylogo:hover{
        scale: 1.19;
         box-shadow:3px 3px 10px orange;
    }
    .myimg{
        height: 30%;
        width: auto;
        transition: transform 0.3s ease;
    }
.myimg:hover {
    transform: scale(1.17) rotate(5deg);
}
================================ */
.header {
  background: #ffffff;
  box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
  padding: 15px 0;
}

/* Keep logo left & menu right */
.header .container {
  display: flex;
  align-items: center;
  justify-content: space-between !important;
}

/* ===============================
   LOGO
================================= */
.mylogo{
        box-shadow: 2px 2px 5px orange;
        border-radius: 50%;
        height: 60px;
        width: 60px;
        transition: 1s;
    }
    .mylogo:hover{
        scale: 1.19;
         box-shadow:3px 3px 10px orange;
    }
    .myimg{
        height: 30%;
        width: auto;
        margin:10px;
        padding:10px;
        transition: transform 0.3s ease;
    }
.myimg:hover {
    transform: scale(1.17) rotate(5deg);
}

/* ===============================
   NAVIGATION MENU (RIGHT SIDE)
================================= */
.navmenu ul {
  list-style: none;
  display: flex;
  gap: 30px;
  margin: 0;
  padding: 0;
}

.navmenu ul li a {
  text-decoration: none;
  font-size: 16px;
  font-weight: 500;
  color: #333;
  position: relative;
  padding: 8px 0;
  transition: 0.3s ease;
}

/* Orange underline animation */
.navmenu ul li a::after {
  content: "";
  position: absolute;
  left: 0;
  bottom: -5px;
  width: 0%;
  height: 3px;
  background: #ff6a00;
  transition: 0.3s ease;
  border-radius: 2px;
}

.navmenu ul li a:hover::after,
.navmenu ul li a.active::after {
  width: 100%;
}

.navmenu ul li a:hover,
.navmenu ul li a.active {
  color: #ff6a00;
}

/* ===============================
   MOBILE MENU
================================= */
.mobile-nav-toggle {
  font-size: 26px;
  cursor: pointer;
  color: #ff6a00;
  display: none;
}

/* Responsive */
@media (max-width: 991px) {
  .header .container {
    justify-content: space-between !important;
  }

  .navmenu ul {
    position: absolute;
    top: 70px;
    left: 0;
    background: white;
    flex-direction: column;
    width: 220px;
    padding: 20px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.1);
    display: none;
    border-radius: 0 10px 10px 0;
  }

  .navmenu ul.show {
    display: flex;
  }

  .mobile-nav-toggle {
    display: block;
  }
}
  .sitename{
  font-size:32px;
  font-weight:700;
  letter-spacing:2px;
  font-family:cursive;
  margin:10px;
  color:#ff6a00;   /* main orange color */
  margin:0;
  transition:0.3s ease;
}

/* Hover effect (no underline) */
.sitename:hover{
  color:#ff8c1a;
  transform:scale(1.05);
}
  </style>
</head>
<body>

   <header id="header" class="header d-flex align-items-center sticky-top">
    <div class="container position-relative d-flex align-items-center justify-content-between">

      <a href="index.html" class="logo d-flex align-items-center me-auto me-xl-0">
        <!-- Uncomment the line below if you also wish to use an image logo -->
        <!-- <img src="assets/img/logo.png" alt=""> -->
        <h1 class="sitename">FOODEE</h1>
        <span>.</span>
      </a>

      <nav id="navmenu" class="navmenu">
        <ul>
          <li><a href="#hero" class="active">Home<br></a></li>
          <li><a href="../User_Login.aspx">User LogIn</a></li>
          
          <li><a href="../Admin_Login.aspx">Admin LogIn</a></li>
          
          
        </ul>
        <i class="mobile-nav-toggle d-xl-none bi bi-list"></i>
      </nav>
    </div>
  </header>
  <div class ="my_box">
    <form id="form1" runat="server">
    
    <div class="login-card">

    <!-- Left Side -->
    <div class="login-left col-md-6">
        <img src="../image/logoimg.jpeg" alt="Logo" class="form-logo myimg">

      <h2>Order & Eat Delicious Food</h2>
      <p>Fresh ingredients, fast delivery, and happiness on your plate. Sign in and enjoy your favorite meals anytime.</p>
    </div>

    <!-- Right Side -->
    <div class="login-right col-md-6 col-12">

      <!-- Logo Above Form -->
      <img src="../image/logo2.png" alt="Logo" class="form-logo mylogo" >

      <h1>Welcome Back!</h1>
      <p class="description">
        Sign in to continue and enjoy delicious meals delivered to your door.
      </p>

   
        <div class="mb-3">
            <asp:TextBox ID="txtemail" runat="server" class="form-control" placeholder="Email" required></asp:TextBox>
        </div>

        <div class="mb-3 position-relative">
          <asp:TextBox ID="txtpass" runat="server" class="form-control" placeholder="Password" required></asp:TextBox>
        </div>

        
      <asp:Button ID="Button1" runat="server" Text="Login" onclick="Button1_Click1"  class="login-btn w-100"/>
        <div class="Login-link">
        Don't have an account..?
        <a href="Registration.aspx">Register here</a>
    </div>
        
      </form>
   </div>

<script>
  function togglePassword() {
    const pwdInput = document.getElementById("password");
    const btn = document.querySelector(".toggle-password");

    if (pwdInput.type === "password") {
      pwdInput.type = "text";
      btn.textContent = "Hide";
    } else {
      pwdInput.type = "password";
      btn.textContent = "Show";
    }
  }
</script>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
