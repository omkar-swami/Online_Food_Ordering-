using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace FoodorderSystem.Search
{
    public partial class Invoice : System.Web.UI.Page
    {
        SqlConnection cn;
        SqlCommand cmd;
        SqlDataReader dr;
        static int flag = 0;


        public void openconn()
        {
            cn = new SqlConnection();
            cn.ConnectionString = "Data Source=DESKTOP-PLEAPHM;Initial Catalog=Fooddb;Integrated Security=True";
            cn.Open();
        }
        protected void Page_Load(object sender, EventArgs e)
        {
            openconn();
            // Amount Details for Receipt
            if (Session["payId"] != null && Session["OrderId"] != null && Session["cust_id"] != null)
            {
                int payId = Convert.ToInt32(Session["payId"]);
                int OrderId = Convert.ToInt32(Session["OrderId"]);
                int cust_id = Convert.ToInt32(Session["cust_id"]);

                string Pay_date = Session["pay_date"].ToString();
                cmd = new SqlCommand();
                cmd.Connection = cn;
                cmd.CommandText = "select * from Customer where cust_id=@cust_id";
                cmd.Parameters.AddWithValue("@cust_id", cust_id);
                dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    string cust_data = "<div class='header'><div class='logo'><h1>Foddie</h1> <p>Fresh Ingredients,Authentic Taste,Unmatched Quality..!</p></div>" +
                        "<div class='title'> <h1>INVOICE</h1>"
                + "<p>Invoice Id:" + payId + " </p>" +
                 " <p>Date:" + Pay_date + "</p>" +
                 "</div></div>" +
                "<!-- Customer Info -->" +
         "<div class='customer-info'>" +
             "<h3>Invoice To:</h3>" +
             "<p>Customer Name:" + dr["full_name"] + "</p>" +
             "<p>Address" + dr["Address"] + " " + dr["Pincode"] + "</p>" +
             "<p>Mobile:" + dr["Contact_No"] + "</p>" +
             "<p>Email:" + dr["Email"] + "</p>"
        + " </div>";
                    PlaceHolder1.Controls.Add(new LiteralControl(cust_data));
                }
                cmd.Parameters.Clear();
                dr.Close();

                cmd.CommandText = "select OrderDetId,OrderId,ItemMaster.item_nm,item_Rate,item_Qty,item_Amt from OrderDetails,ItemMaster where OrderDetails.item_id=itemMaster.item_Id and OrderDetails.OrderId=@OrderId";
                cmd.Parameters.AddWithValue("@OrderId", OrderId);
                dr = cmd.ExecuteReader();

                string item_head = "<table> " +
                 "<tr> <th> Sr.No</th> <th>Item name</th> <th>Rate</th> <th>Quantity</th> <th>Total</th> </tr>";
                PlaceHolder1.Controls.Add(new LiteralControl(item_head));
                string table_row;
                int srno = 1;
                while (dr.Read())
                {

                    table_row = "<tr> <td>" + srno + "</td>" +
                        "<td>" + dr["item_nm"] + "</td> <td>" + dr["item_Rate"] + "</td><td>" + dr["item_Qty"] + "</td><td>" + dr["item_Amt"] + "</td>";
                    PlaceHolder1.Controls.Add(new LiteralControl(table_row));
                    srno += 1;

                }
                PlaceHolder1.Controls.Add(new LiteralControl("</table>"));
                cmd.Parameters.Clear();
                dr.Close();
                int id = OrderId;
                cmd.CommandText = "select * from OrderMaster where OrderId=@id";
                cmd.Parameters.AddWithValue("@id", id);
                dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    string total_data = "<div class='total'>" +
                   "<p>Original Amount ₹ :" + dr["OrderAmt"] + "</p>" +
                  " <p>GST(5%) : ₹ " + dr["OrderGSTAmt"] + "</p>" +
                  "<h2>Grand_Total : ₹ " + dr["OrderGrandTot"] + "</h2></div>"
                  + "<div class='footer'>" + "<p>Thank you for your order..!</p>" +
       "<p>Phone: 9676543245 | Address: Pune | Website: www.foodie.com</p></div>";
                    PlaceHolder1.Controls.Add(new LiteralControl(total_data));
                }

                dr.Close();
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            Response.Redirect("../CustomerDashboard.aspx");
        }
    }
}