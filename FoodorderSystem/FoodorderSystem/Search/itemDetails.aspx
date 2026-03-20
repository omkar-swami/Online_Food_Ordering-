 <%@ Page Language="C#" AutoEventWireup="true" CodeBehind="itemDetails.aspx.cs" Inherits="FoodorderSystem.Search.itemDetails" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>itemDetails</title>
 <style>
/* Page Background */
body {
    font-family: 'Segoe UI', sans-serif;
    background-color: #fff7f0;
    margin: 0;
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
/* Wrapper */
.product-wrapper {
    width: 70%;
    margin: 40px auto;
}

/* Main Product Box */
.main-box {
    display: flex;
    justify-content: space-between;
    align-items: center;
    background: white;
    padding: 40px;
    border-radius: 15px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.08);
}

/* Info Section */
.info-section {
    width: 55%;
}

.welcome {
    color: #ff6600;
    font-size: 28px;
    margin-bottom: 5px;
}

.title {
    margin-bottom: 20px;
    font-weight: 600;
    color: #444;
}

.name {
    font-size: 24px;
    font-weight: bold;
    color: #ff6600;
    margin-bottom: 15px;
}

.info-section p {
    font-size: 16px;
    margin: 8px 0;
}

.info-section span {
    font-weight: 600;
    color: #ff6600;
}

.description {
    margin-top: 15px;
    line-height: 1.6;
}

/* Image Section */
.img-section {
    width: 40%;
    text-align: center;
}

.product-img {
    width: 100%;
    max-height: 350px;
    object-fit: cover;
    border-radius: 12px;
    transition: transform 0.3s ease;
}

.product-img:hover {
    transform: scale(1.05);
}

/* Quantity + Button Section */
.cart-action {
    margin-top: 30px;
    text-align: center;
    background: white;
    padding: 25px;
    border-radius: 12px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.05);
}

.qty-label {
    display: block;
    font-weight: 600;
    margin-bottom: 10px;
    color: #444;
}

.qty-box {
    width: 250px;
    padding: 8px;
    text-align: center;
    border: 2px solid #ff6600;
    border-radius: 8px;
    margin-right: 15px;
    font-size: 16px;
}

/* Orange Button */
.btn-orange {
    background-color: #ff6600;
    color: white;
    padding: 10px 25px;
    border: none;
    border-radius: 25px;
    cursor: pointer;
    font-weight: 600;
    transition: 0.3s;
}

.btn-orange:hover {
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

    <div class="product-wrapper">

        <asp:PlaceHolder ID="PlaceHolder1" runat="server"></asp:PlaceHolder>

        <!-- Quantity Section -->
        <div class="cart-action">
            <label class="qty-label">Enter Quantity</label>
            <asp:TextBox ID="txtQty" runat="server" CssClass="qty-box"></asp:TextBox>

            <asp:Button ID="btnAddTocart"
                runat="server"
                Text="🛒 Add To Cart"
                CssClass="btn-orange"
                OnClick="btnAddTocart_Click" />
        </div>

    </div>

</form>
    </body>
</html>
