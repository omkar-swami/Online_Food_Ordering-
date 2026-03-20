<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ShowCart.aspx.cs" Inherits="FoodorderSystem.Search.ShowCart" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style>
       /* Page Styling */
body {
    font-family: 'Segoe UI', sans-serif;
    background-color: #fff7f0;
    margin: 0;
    padding: 0;
}

/* Top Bar */
.top-bar {
    width: 100%;
    padding: 15px 30px;
    text-align: right;
    background: white;
    box-shadow: 0 2px 8px rgba(0,0,0,0.08);
}

.date-box {
    border: none;
    background-color: #fff3e6;
    padding: 8px 15px;
    border-radius: 20px;
    color: #ff6600;
    font-weight: 600;
    text-align: center;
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

/* Cart Wrapper */
.cart-wrapper {
    width: 85%;
    margin: 30px auto;
    background: white;
    padding: 30px;
    border-radius: 12px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.08);
}

/* Cart Title */
.mybox h1 {
    color: #ff6600;
    text-align: center;
    margin-bottom: 25px;
}

/* Modern Table */
.cart-table {
    width: 100%;
    border-collapse: collapse;
    overflow: hidden;
    border-radius: 10px;
}

.cart-table th {
    background-color: #ff6600;
    color: white;
    padding: 14px;
    text-transform: uppercase;
    font-size: 14px;
}

.cart-table td {
    padding: 15px;
    text-align: center;
    border-bottom: 1px solid #f2f2f2;
}

.cart-table tr:hover {
    background-color: #fff3e6;
    transition: 0.3s;
}

/* Product Image */
.cart-img {
    border-radius: 8px;
    transition: transform 0.3s;
}

.cart-img:hover {
    transform: scale(1.1);
}

/* Total Section */
.total-section {
    margin-top: 25px;
    text-align: right;
    background: #fff3e6;
    padding: 20px;
    border-radius: 10px;
}

.total-section p {
    font-size: 16px;
    margin: 8px 0;
    font-weight: 600;
}

.total-section p:last-child {
    font-size: 18px;
    color: #ff6600;
}

/* Buttons */
.form-container {
    text-align: center;
    margin: 25px 0;
}

.btn-orange 
{
    width:200px;
    background-color: #ff6600;
    color: white;
    padding: 25px;
    border: none;
    border-radius: 25px;
    margin: 10px;
    cursor: pointer;
    transition: 0.3s;
    font-size:larger;
}

.btn-orange:hover {
    background-color: #e65c00;
}

.btn-green 
{
    width:200px;
    background-color: #28a745;
    color: white;
    padding: 25px;
    border: none;
    border-radius: 25px;
    margin: 10px;
    cursor: pointer;
    transition: 0.3s;
    font-size:larger;
}

.btn-green:hover {
    background-color: #218838;
}
.Remove-btn {
    display: inline-block;
    padding: 6px 12px;
    background-color: #dc3545; /* red */
    color: #ffffff;
    text-decoration: none;
    border-radius: 4px;
    font-size: 14px;
    font-family: Arial, sans-serif;
    transition: background-color 0.3s ease;
}

.Remove-btn:hover {
    background-color: #b02a37; /* darker red on hover */
}

.Remove-btn:active {
    transform: scale(0.96);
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

   

    <!-- Cart Container -->
    <div class="cart-wrapper">
      <asp:TextBox ID="Date" runat="server"
            CssClass="date-box"
            Enabled="False"></asp:TextBox>
        <asp:PlaceHolder ID="PlaceHolder1" runat="server"></asp:PlaceHolder>
    </div>

    <!-- Buttons -->
    <div class="form-container">
        <asp:Button ID="Button1" runat="server"
            CssClass="btn-orange"
            OnClick="Button1_Click"
            Text="Search All" />

        <asp:Button ID="Button2" runat="server"
            CssClass="btn-green"
            Text="Make Payment"
            OnClick="Button2_Click" />
    </div>

</form>
    <script type="text/javascript">
        window.onload = function () {
            var today = new Date();
            var formattedDate = today.toISOString().split('T')[0];

            document.getElementById('<%= Date.ClientID %>').value = formattedDate;
        };
</script>
</body>
</html>
