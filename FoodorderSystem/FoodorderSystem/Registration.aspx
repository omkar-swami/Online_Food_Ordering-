<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Registration.aspx.cs" Inherits="FoodorderSystem.Resistration" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Registration</title>
 

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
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


    .registration-card {
        background: #ffffff;
        padding: 40px;
        border-radius: 15px;
        box-shadow: 0 10px 30px rgba(0,0,0,0.2);
        width: 500px;
        height:auto;
        max-width: 450px;
    }

    .registration-card h2 {
        text-align: center;
        margin-bottom: 25px;
        color: #ff7a00;
        font-weight: 700;
    }

    .form-control {
        border-radius: 10px;
        padding: 12px;
        border: 1px solid #ddd;
        transition: 0.3s;
    }

    .form-control:focus {
        border-color: #ff7a00;
        box-shadow: 0 0 5px rgba(255,122,0,0.4);
    }

    .registration-btn {
        background: #ff7a00;
        border: none;
        padding: 12px;
        border-radius: 10px;
        font-weight: 600;
        color: white;
        transition: 0.3s;
        
    }

    .registration-btn:hover {
        background: #e56700;
        transform: translateY(-2px);
        box-shadow: 0 5px 15px rgba(0,0,0,0.2);
    }

    .toggle-password {
        position: absolute;
        right: 10px;
        top: 50%;
        transform: translateY(-50%);
        background: none;
        border: none;
        color: #ff7a00;
        font-weight: 600;
        cursor: pointer;
    }

    .toggle-password:hover {
        text-decoration: underline;
    }

    .Registration-link {
        text-align: center;
        margin-top: 15px;
    }

    .Registration-link a {
        color: #ff7a00;
        font-weight: 600;
        text-decoration: none;
    }

    .Registration-link a:hover {
        text-decoration: underline;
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
   <form id="form2" runat="server">
<div class="registration-card">
    <h2>Create Account</h2>
       <div class="mb-3">
            <asp:TextBox ID="txtname" runat="server" class="form-control" placeholder="Enter full name" required></asp:TextBox>
        </div>

       <div class="mb-3 ">
            <asp:TextBox ID="txtcontact" runat="server" class="form-control" placeholder=" contact" required></asp:TextBox>
        </div>

        <div class="mb-3">
            <asp:TextBox ID="txtemail" runat="server" class="form-control" placeholder="email" required></asp:TextBox>
        </div>

        <div class="mb-3">
            <asp:TextBox ID="txtaddress" runat="server" class="form-control" placeholder=" address" required></asp:TextBox>
        </div>

        <div class="mb-3">
            <asp:TextBox ID="txtpincode" runat="server" class="form-control" placeholder=" pincode" required></asp:TextBox>
        </div>

        <div class="mb-3 position-relative">
            <asp:TextBox ID="txtpass" runat="server" class="form-control" placeholder=" password" required></asp:TextBox>
        </div>

        
       <asp:Button ID="btnregister" runat="server" Text="Register Now"   
           class="registration-btn" onclick="btnregister_Click"/>
        <div class="Registration-link">
        Don't have an account..?
        <a href="User_Login.aspx">Login here</a>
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