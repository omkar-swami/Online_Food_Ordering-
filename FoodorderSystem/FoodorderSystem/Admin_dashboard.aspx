<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Admin_dashboard.aspx.cs" Inherits="FoodorderSystem.Admin_dashboard" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admin Dashboard</title>
     <style type="text/css">
    h2
    {
        
    color: white;
    background: linear-gradient(135deg, #ff8c00, #ff6f00);
    padding: 15px;
    text-align: center;
    font-family: serif;
    letter-spacing: 1px;
    box-shadow: 0 4px 10px rgba(255, 140, 0, 0.3);
}
      
 /* ================= GLOBAL ================= */
body {
    margin: 0;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background-color: #ffffff; /* White background */
}

/* ================= PAGE TITLE ================= */
.page-title {
    background: linear-gradient(135deg, #ff8c00, #ff6f00);
    color: white;
    padding: 20px;
    text-align: center;
    font-size: 24px;
    font-weight: 600;
    letter-spacing: 1px;
    box-shadow: 0 4px 10px rgba(0,0,0,0.1);
}

/* ================= MENU TABLE DESIGN ================= */
.style1 {
    width: 92%;
    margin: 40px auto;
    background: #fff7f0; /* Very light orange */
    border-collapse: separate;
    border-spacing: 15px;
    padding: 25px;
    border-radius: 12px;
    box-shadow: 0 6px 20px rgba(255, 140, 0, 0.15);
}

/* Menu Buttons */
.style1 a {
    display: block;
    padding: 12px 18px;
    text-decoration: none;
    color: white;
    background: linear-gradient(135deg, #ff8c00, #ff6f00);
    border-radius: 8px;
    font-size: 14px;
    font-weight: 500;
    text-align: center;
    transition: all 0.3s ease;
}

.style1 a:hover {
    background: linear-gradient(135deg, #ff6f00, #e65100);
    transform: translateY(-3px);
    box-shadow: 0 6px 15px rgba(255, 111, 0, 0.3);
}

/* ================= RESPONSIVE ================= */
@media screen and (max-width: 768px) {
    .style1 td {
        display: block;
        width: 100%;
    }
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
    <div>
    <h2>Admin dashboard</h2>
     <table class="style1">
            <tr>
                <td class="style2">
                    <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/Category.aspx">Category</asp:HyperLink>
                </td>
                <td>
                    <asp:HyperLink ID="HyperLink2" runat="server" 
                        NavigateUrl="~/Reoprts/frmCategory.aspx">Category List</asp:HyperLink>
                </td>
                <td>
                    <asp:HyperLink ID="HyperLink13" runat="server" 
                        NavigateUrl="~/Reoprts/frmCategoryWiseItemMaster.aspx">CategoryWiseItemMaster</asp:HyperLink>
                </td>
                <td>
                    <asp:HyperLink ID="HyperLink18" runat="server" 
                        NavigateUrl="~/Reoprts/frmDateWiseOrderMaster.aspx">DateWiseOrderMaster</asp:HyperLink>
                </td>
            </tr>
            <tr>
                <td class="style3">
                    <asp:HyperLink ID="HyperLink3" runat="server" NavigateUrl="~/Customer.aspx">Customer</asp:HyperLink>
                </td>
                <td class="style4">
                    <asp:HyperLink ID="HyperLink4" runat="server" 
                        NavigateUrl="~/Reoprts/frmCustomer.aspx">CustomerList</asp:HyperLink>
                </td>
                <td class="style4">
                    <asp:HyperLink ID="HyperLink14" runat="server" 
                        NavigateUrl="~/Reoprts/frmCustomerWiseOrderMaster.aspx">CustomerWiseOrderMaster</asp:HyperLink>
                </td>
                <td class="style4">
                    <asp:HyperLink ID="HyperLink19" runat="server" 
                        NavigateUrl="~/Reoprts/frmDateWisePayment.aspx">DateWisePayment</asp:HyperLink>
                </td>
            </tr>
            <tr>
                <td class="style2">
                    <asp:HyperLink ID="HyperLink5" runat="server" NavigateUrl="~/ItemMaster.aspx">ItemMaster</asp:HyperLink>
                </td>
                <td>
                    <asp:HyperLink ID="HyperLink6" runat="server" 
                        NavigateUrl="~/Reoprts/frmItemMaster.aspx">ItemMasterList</asp:HyperLink>
                </td>
                <td>
                    <asp:HyperLink ID="HyperLink15" runat="server" 
                        NavigateUrl="~/Reoprts/frmItemMasterWiseOrderDetails.aspx">ItemMasterWiseOrderDetails</asp:HyperLink>
                </td>
                <td>
                    &nbsp;</td>
            </tr>
            <tr>
                <td class="style2">
                    <asp:HyperLink ID="HyperLink7" runat="server" NavigateUrl="~/OrderDetails.aspx">OrderDetails</asp:HyperLink>
                </td>
                <td>
                    <asp:HyperLink ID="HyperLink8" runat="server" 
                        NavigateUrl="~/Reoprts/frmOrderDetails.aspx">OrderDetailList</asp:HyperLink>
                </td>
                <td>
                    <asp:HyperLink ID="HyperLink16" runat="server" 
                        NavigateUrl="~/Reoprts/frmOderMasterWisePayment.aspx">OderMasterWisePayment</asp:HyperLink>
                </td>
                <td>
                    &nbsp;</td>
            </tr>
            <tr>
                <td class="style2">
                    <asp:HyperLink ID="HyperLink9" runat="server" NavigateUrl="~/OrderMaster.aspx">OrderMaster</asp:HyperLink>
                </td>
                <td>
                    <asp:HyperLink ID="HyperLink10" runat="server" 
                        NavigateUrl="~/Reoprts/frmOrderMaster.aspx">OrderMasterList</asp:HyperLink>
                </td>
                <td>
                    <asp:HyperLink ID="HyperLink17" runat="server" 
                        NavigateUrl="~/Reoprts/frmOrderMasterWiseOrderDetails.aspx">OrderMasterWiseOrderDetails</asp:HyperLink>
                </td>
                <td>
                    &nbsp;</td>
            </tr>
            <tr>
                <td class="style2">
                    <asp:HyperLink ID="HyperLink11" runat="server" NavigateUrl="~/Payment.aspx">Payment</asp:HyperLink>
                </td>
                <td>
                    <asp:HyperLink ID="HyperLink12" runat="server" 
                        NavigateUrl="~/Reoprts/frmPayment.aspx">PaymentList</asp:HyperLink>
                </td>
                <td>
                    &nbsp;</td>
                <td>
                    &nbsp;</td>
            </tr>
        </table>
    
    </div>
    </div>
    </form>
</body>
</html>
