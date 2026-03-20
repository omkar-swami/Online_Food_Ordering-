<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SearchAll.aspx.cs" Inherits="FoodorderSystem.Search.SearchAll" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title> 
            SearchAll
    </title>  
    <style>
/* =========================================
   GOOGLE FONT
========================================= */
@import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap');

/* =========================================
   BODY & PAGE
========================================= */
body {
    margin: 0;
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(120deg, #fff5eb, #ffe3cc);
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
/* Page Container */
.page-container {
    width: 92%;
    margin: auto;
    padding-bottom: 50px;
}

/* =========================================
   PAGE TITLE
========================================= */
.page-title {
    text-align: center;
    padding: 20px;
    color: white;
    font-size: 30px;
    font-weight: 600;
    background: linear-gradient(135deg, #ff8c00, #ff5e00);
    border-radius: 12px;
    margin-top: 25px;
    letter-spacing: 1px;
    box-shadow: 0 10px 30px rgba(255,120,0,0.35);
}

/* =========================================
   SEARCH BOX
========================================= */
.search-box {
    margin: 35px auto;
    width: fit-content;
    display: flex;
    align-items: center;
    gap: 12px;
    padding: 18px 25px;
    border-radius: 14px;
    background: rgba(255,255,255,0.65);
    backdrop-filter: blur(10px);
    box-shadow: 0 8px 25px rgba(0,0,0,0.08);
    flex-wrap: wrap; /* wrap items on small screens */
}

.search-box p {
    margin: 0;
    font-size: 14px;
    font-weight: 500;
    color: #444;
}

/* Dropdown Styling */
.dropdown {
    padding: 10px 12px;
    border-radius: 8px;
    border: 1px solid #ddd;
    font-size: 14px;
    outline: none;
    transition: 0.25s;
}

.dropdown:focus {
    border-color: #ff7a00;
    box-shadow: 0 0 0 2px rgba(255,122,0,0.15);
}

/* Search Button */
.search-btn {
    padding: 10px 22px;
    border: none;
    background: linear-gradient(135deg, #ff8c00, #ff5e00);
    color: white;
    border-radius: 8px;
    font-weight: 600;
    cursor: pointer;
    transition: all .3s ease;
}

.search-btn:hover {
    transform: translateY(-3px);
    box-shadow: 0 8px 20px rgba(255,120,0,0.35);
}

/* =========================================
   PRODUCT GRID
========================================= */
.outer-box {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
    justify-items: center; /* Center cards if few items */
    gap: 28px;
    padding: 30px;
    margin: 0 auto;
    max-width: 1200px;
}

/* =========================================
   PRODUCT CARD
========================================= */
.inner-box {
    width: 100%;
    max-width: 260px;
    background: white;
    border-radius: 14px;
    padding: 15px;
    text-align: center;
    box-shadow: 0 10px 30px rgba(0,0,0,0.08);
    transition: all .35s ease;
    position: relative;
    overflow: hidden;
}

/* Top Gradient Border */
.inner-box::before {
    content: '';
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 4px;
    background: linear-gradient(90deg, #ff8c00, #ff5e00);
}

/* Card Hover */
.inner-box:hover {
    transform: translateY(-10px);
    box-shadow: 0 18px 40px rgba(0,0,0,0.15);
}

/* Product Image */
.inner-box img {
    width: 100%;
    height: 180px;
    object-fit: cover;
    border-radius: 10px;
    transition: transform .4s ease;
}

.inner-box:hover img {
    transform: scale(1.05);
}

/* Product Name */
.name {
    font-size: 18px;
    font-weight: 600;
    margin-top: 12px;
    color: #333;
}

/* Product Type */
.type {
    font-size: 14px;
    color: #ff6a00;
    margin: 6px 0;
}

/* Product Price */
.rate {
    font-size: 18px;
    font-weight: 600;
    color: #2e7d32;
    margin: 8px 0;
}

/* Details Button */
.btn-details {
    display: inline-block;
    margin-top: 10px;
    padding: 9px 18px;
    background: linear-gradient(135deg, #ff8c00, #ff5e00);
    color: white;
    text-decoration: none;
    border-radius: 8px;
    font-size: 14px;
    transition: all .3s ease;
}

.btn-details:hover {
    transform: translateY(-2px);
    box-shadow: 0 6px 18px rgba(255,111,0,0.35);
}

/* =========================================
   RESPONSIVE STYLING
========================================= */
@media (max-width: 768px) {
    .search-box {
        width: 90%;
        gap: 10px;
        padding: 15px;
        justify-content: center;
    }

    .outer-box {
        grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
        gap: 20px;
        padding: 20px;
    }

    .inner-box {
        max-width: 220px;
    }

    .page-title {
        font-size: 26px;
        padding: 16px;
    }
}

@media (max-width: 480px) {
    .search-box {
        flex-direction: column;
        gap: 8px;
    }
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
         <div class="page-container">

            <h1 class="page-title">Explore Delicious Food</h1>

            <div class="search-box">
                <p>Select Category</p>
                <asp:DropDownList ID="DropDownList1" runat="server" CssClass="dropdown"></asp:DropDownList>
                <p>Select veg/Non-Veg</p>
                <asp:DropDownList ID="DropDownList2" runat="server" CssClass="dropdown">
                    <asp:ListItem Value="0">Search All</asp:ListItem>
                    <asp:ListItem>Veg</asp:ListItem>
                    <asp:ListItem>Non-Veg</asp:ListItem>
                </asp:DropDownList>
                <asp:Button ID="Button1" runat="server" Text="Search" CssClass="search-btn" onclick="Button1_Click" />
            </div>

            <asp:PlaceHolder ID="PlaceHolder1" runat="server"></asp:PlaceHolder>

        </div>
    
    </form>
</body>
</html>
