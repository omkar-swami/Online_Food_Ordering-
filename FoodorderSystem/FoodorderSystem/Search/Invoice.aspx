<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Invoice.aspx.cs" Inherits="FoodorderSystem.Search.Invoice" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style>
body {
    font-family: 'Segoe UI', Arial, sans-serif;
    background: linear-gradient(135deg,#eef2f7,#dfe9f3);
    margin: 0;
    padding: 40px 0;
    display: flex;
    justify-content: center;
}

/* Invoice Container */
form {
    width: 50%;
    min-width: 650px;
    background: #ffffff;
    padding: 40px;
    border-radius: 14px;
    box-shadow: 0 15px 40px rgba(0,0,0,0.15);
    position: relative;
}

/* Top Accent Line */
form:before{
    content:"";
    position:absolute;
    top:0;
    left:0;
    width:100%;
    height:6px;
    background: linear-gradient(90deg,#ff7a00,#ffb347);
    border-radius:14px 14px 0 0;
}

/* Header */
.header {
    display:flex;
    justify-content:space-between;
    align-items:center;
    margin-bottom:25px;
}

.logo h1{
    color:#ff7a00;
    font-size:34px;
    margin:0;
    letter-spacing:1px;
}

.logo p{
    font-size:13px;
    color:#777;
    margin-top:4px;
}

.title{
    text-align:right;
}

.title h1{
    margin:0;
    font-size:30px;
    color:#333;
}

.title p{
    margin:4px 0;
    font-size:14px;
    color:#666;
}

/* Customer Info */
.customer-info{
    background:#fff8f2;
    padding:18px;
    border-left:5px solid #ff7a00;
    border-radius:8px;
    margin-bottom:25px;
}

.customer-info h3{
    margin-top:0;
    color:#333;
}

.customer-info p{
    margin:6px 0;
    color:#555;
    font-size:14px;
}

/* Table */
table{
    width:100%;
    border-collapse:collapse;
    margin-bottom:25px;
}

table th{
    background:linear-gradient(90deg,#ff7a00,#ff9f40);
    color:white;
    padding:12px;
    font-weight:600;
    font-size:15px;
}

table td{
    padding:12px;
    border-bottom:1px solid #eee;
    font-size:14px;
    color:#444;
}

table tr:nth-child(even){
    background:#fff5ec;
}

table tr:hover{
    background:#ffe6d1;
    transition:0.2s;
}

/* Total Section */
.total{
    margin-top:10px;
    padding:18px;
    background:#fafafa;
    border-radius:8px;
    border:1px solid #eee;
    text-align:right;
}

.total p{
    font-size:16px;
    margin:6px 0;
    color:#555;
}

.total h2{
    margin-top:10px;
    font-size:24px;
    color:#ff7a00;
    border-top:2px dashed #ddd;
    padding-top:10px;
}

/* Footer */
.footer{
    margin-top:30px;
    padding-top:15px;
    border-top:1px solid #eee;
    text-align:center;
    color:#777;
    font-size:13px;
}

/* Button */
.green-btn
{
    background-color:Green;
        border-style: none;
            border-color: inherit;
            border-width: medium;
            display:block;
            color:white;
            padding:12px 30px;
            font-size:16px;
            font-weight:600;
            border-radius:8px;
            cursor:pointer;
            transition:all .3s ease;
            box-shadow:0 6px 15px rgba(0,0,0,0.2);
            margin-left: auto;
            margin-right: auto;
            margin-top: 30px;
        }

.green-btn:hover{
    transform:translateY(-3px);
    box-shadow:0 10px 20px rgba(0,0,0,0.25);
}

.green-btn:active{
    transform:translateY(0);
}
    </style>
</head>
<body>
    <form id="form1" runat="server">
<asp:PlaceHolder ID="PlaceHolder1" runat="server"></asp:PlaceHolder>
    <asp:Button ID="Button1" runat="server" Text="Go To Home" CssClass="green-btn" onclick="Button1_Click"
        />
    </form>
</body>
</html>
