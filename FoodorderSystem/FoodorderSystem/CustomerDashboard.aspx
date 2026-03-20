<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CustomerDashboard.aspx.cs" Inherits="FoodorderSystem.CustomerDashboard" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />

<!-- Bootstrap JS (optional but recommended) -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <style>
body {
    margin: 0;
    background: linear-gradient(to right, #fff7f0, #ffffff);
    font-family: 'Segoe UI', sans-serif;
}
/* ===============================
   HEADER
================================= */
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
.dashboard-container {
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
}

.dashboard-card {
    width: 100%;
    padding: 50px;
    border-radius: 20px;
    background-color: #ffffff;
    border-top: 6px solid #ff6600;
}

.dashboard-title {
    color: #ff6600;
    font-weight: 700;
}

.user-name {
    font-size: 18px;
    color: #666;
}

.action-box {
    background: #fff8f2;
    padding: 25px;
    border-radius: 12px;
    transition: 0.3s ease;
}

.action-box:hover {
    transform: translateY(-5px);
}

.theme-btn {
    background-color: #ff6600;
    color: #fff;
    border: none;
    border-radius: 8px;
    padding: 10px;
    font-weight: 600;
    transition: 0.3s;
}

.theme-btn:hover {
    background-color: #e65c00;
}
    </style>
</head>
<body class="index-page">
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
<form id="form1" runat="server">

    <div class="container-fluid dashboard-container">

        <div class="row justify-content-center w-100">
            <div class="col-lg-10 col-xl-8">

                <div class="dashboard-card shadow">

                    <div class="text-center mb-4">
                        <h1 class="dashboard-title">Customer Dashboard</h1>
                        <asp:Label ID="cust" runat="server" CssClass="user-name"></asp:Label>
                    </div>

                    <div class="row g-4">

                        <div class="col-md-4">
                            <div class="action-box text-center">
                                <h5>Search Food</h5>
                                <asp:Button ID="btnsearchAll" runat="server"
                                    Text="Search All Food"
                                    CssClass="btn theme-btn w-100 mt-3" onclick="btnsearchAll_Click" />
                            </div>
                        </div>

                        <div class="col-md-4">
                            <div class="action-box text-center">
                                <h5>My Orders</h5>
                                <asp:Button ID="btnOrders" runat="server"
                                    Text="View Orders"
                                    CssClass="btn theme-btn w-100 mt-3" onclick="btnOrders_Click" />
                            </div>
                        </div>

                        

                    </div>

                </div>

            </div>
        </div>

    </div>

</form>
</body>
</html>
