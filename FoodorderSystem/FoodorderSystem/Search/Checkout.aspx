<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Checkout.aspx.cs" Inherits="FoodorderSystem.Search.Checkout" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />

    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Open+Sans:wght@400;500;600&display=swap" rel="stylesheet" />
    <style>
/* Background */
body {
    background: linear-gradient(135deg, #fff7f0, #ffe9db);
    font-family: 'Segoe UI', 'Open Sans', sans-serif;
}

/* Main Container */
.checkout-container {
    max-width: 1000px;
    margin: 60px auto;
}

/* Card Section */
.section-card {
    background: #ffffff;
    border-radius: 18px;
    padding: 35px;
    margin-bottom: 35px;
    box-shadow: 0 15px 35px rgba(255,102,0,0.08);
    transition: all 0.4s ease;
    position: relative;
    overflow: hidden;
}

.section-card:hover {
    transform: translateY(-6px);
    box-shadow: 0 20px 40px rgba(255,102,0,0.15);
}

/* Section Heading */
.section-card h1 {
    font-size: 22px;
    font-weight: 700;
    color: #ff6600;
    margin-bottom: 25px;
    border-left: 5px solid #ff6600;
    padding-left: 12px;
}

/* Labels */
label {
    font-weight: 600;
    color: #444;
    margin-bottom: 6px;
}

/* Inputs */
input, select {
    height: 48px;
    border-radius: 12px !important;
    font-size: 15px;
    border: 2px solid #ffe0cc !important;
    padding-left: 15px;
    transition: all 0.3s ease;
}

/* Focus Effect */
input:focus, select:focus {
    border-color: #ff6600 !important;
    box-shadow: 0 0 0 0.25rem rgba(255,102,0,.25) !important;
    outline: none;
}

/* Disabled fields style */
input[disabled] {
    background-color: #fff5ee !important;
    color: #555;
}

/* Highlight Grand Total */
#txtGrandTot {
    background: #fa9819 !important;
    color: white !important;
    font-weight: bold;
    font-size: 18px;
    border: none !important;
    text-align: center;
}

/* Payment hidden sections */
.credit-card,
.UPI {
    display: none;
    animation: fadeSlide 0.4s ease forwards;
}

/* Animation */
@keyframes fadeSlide {
    from {
        opacity: 0;
        transform: translateY(15px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

/* Submit Button */
#btnsubmit {
    width: 100%;
    height: 55px;
    background: linear-gradient(45deg, #ff6600, #ff8533);
    color: white;
    font-size: 18px;
    font-weight: 600;
    border: none;
    border-radius: 35px;
    transition: all 0.3s ease;
    margin-top: 20px;
}

#btnsubmit:hover {
    transform: scale(1.04);
    box-shadow: 0 10px 25px rgba(255,102,0,0.4);
}

/* Dropdown Styling */
.pay_method {
    cursor: pointer;
}

/* Better spacing inside rows */
.row > div {
    margin-bottom: 10px;
}
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <div class="checkout-container container">

        <!-- CUSTOMER DETAILS -->
        <div class="section-card">
            <h1>Customer Details</h1>
            <div class="row g-3">
                <div class="col-md-6">
                    <label>Customer ID</label>
                    <asp:TextBox ID="txtcust_id" runat="server" CssClass="form-control" 
                        Enabled="False" />
                </div>

                <div class="col-md-6">
                    <label>Customer Name</label>
                    <asp:TextBox ID="txtcust_Nm" runat="server" CssClass="form-control" 
                        Enabled="False" />
                </div>

                <div class="col-md-6">
                    <label>Phone Number</label>
                    <asp:TextBox ID="txtphone" runat="server" CssClass="form-control" 
                        Enabled="False" />
                </div>

                <div class="col-md-6">
                    <label>Email</label>
                    <asp:TextBox ID="txtemail" runat="server" CssClass="form-control" 
                        Enabled="False" />
                </div>

                <div class="col-12">
                    <label>Address</label>
                    <asp:TextBox ID="txtaddress" runat="server" CssClass="form-control" 
                        Enabled="False" />
                </div>
            </div>
        </div>

        <!-- AMOUNT DETAILS -->
        <div class="section-card">
            <h1>Amount Details</h1>
            <div class="row g-3">
                <div class="col-md-6">
                    <label>No. of Items</label>
                    <asp:TextBox ID="txtitems" runat="server" CssClass="form-control" 
                        Enabled="False" />
                </div>

                <div class="col-md-6">
                    <label>Original Amount</label>
                    <asp:TextBox ID="txtOAmt" runat="server" CssClass="form-control" 
                        Enabled="False" />
                </div>

                <div class="col-md-6">
                    <label>GST Amount</label>
                    <asp:TextBox ID="txtGSTAmt" runat="server" CssClass="form-control" 
                        Enabled="False" />
                </div>

                <div class="col-md-6">
                    <label>Grand Total</label>
                    <asp:TextBox ID="txtGrandTot" runat="server" CssClass="form-control" 
                        Enabled="False"  />
                </div>
            </div>
        </div>

        <!-- PAYMENT DETAILS -->
       <div class="section-card">
    <h1>Payment Details</h1>

    <div class="row g-3 align-items-end">

         <!-- date--->
        <div class="col-md-3">
            <label>Date</label>
            <asp:TextBox ID="txtdate" runat="server" CssClass="form-control"
                Enabled="False" />
        </div>

             <!-- Payment method--->
        <div class="col-md-3">
            <label>Select Payment Method</label>
            <<asp:DropDownList ID="DropDownList1" runat="server"
    CssClass="form-control pay_method"
    onchange="handledropdown()">
            <asp:ListItem>Cash</asp:ListItem>
                <asp:ListItem>UPI</asp:ListItem>
                
                <asp:ListItem>credit-card</asp:ListItem>
            </asp:DropDownList>
       </div>

          <!-- Creadit Card--->
        <div class="col-md-3 credit-card" >
            <label>Credit Card Number</label>
            <input type="text" class="form-control" placeholder="XXXX-XXXX-XXXX-XXXX" />
        </div>

         <!-- UPI--->
        <div class="col-md-3 UPI">
            <label>UPI ID</label>
            <input type="text" class="form-control" placeholder="name@upi" />
        </div>
      
             
         <!-- Button--->
         <div>
       <asp:Button ID="btnsubmit" runat="server" Text="Submit" CssClass="submit-btn" 
                 onclick="btnsubmit_Click" />
       </div>
</div>
</div>
    </form>

    <script>
        function handledropdown() {

            var method = document.getElementById('<%= DropDownList1.ClientID %>').value;

            var card = document.querySelector(".credit-card");
            var upi = document.querySelector(".UPI");

            card.style.display = "none";
            upi.style.display = "none";

            if (method === "credit-card") {
                card.style.display = "block";
            }

            if (method === "UPI") {
                upi.style.display = "block";
            }
        }
</script>
</body>
</html>
