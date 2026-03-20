using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace FoodorderSystem.Search
{
    public partial class CustomerOrder : System.Web.UI.Page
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
            if (!IsPostBack)
            {
                if (Session["cust_id"] != null)
                {
                    loadOrders();
                }
                else
                {
                    Response.Redirect("CustomerLogin.aspx");
                }
            }
        }
        public void loadOrders()
        {
            openconn();

            string custid = Session["cust_id"].ToString();

           
            cmd = new SqlCommand();
            cmd.Connection = cn;
            cmd.CommandText = "select * from Ordermaster where cust_Id=@cid";
            cmd.Parameters.AddWithValue("@cid", custid);

            dr = cmd.ExecuteReader();

            
            PlaceHolder1.Controls.Add(new LiteralControl("<div class='mycontainer'>"));

          
            PlaceHolder1.Controls.Add(new LiteralControl("<table>"));
            PlaceHolder1.Controls.Add(new LiteralControl("<tr>" +
                "<th>Sr.No</th>" +
                "<th>Order Date</th>" +
                "<th>Original Amount</th>" +
                "<th>GST Amount</th>" +
                "<th>Grand Total</th>" +
                
                "</tr>"));

            int srno = 1;
            while (dr.Read())
            {
                PlaceHolder1.Controls.Add(new LiteralControl("<tr>" +
                    "<td>" + srno + "</td>" +
                    "<td>" + Convert.ToDateTime(dr["OrderDate"]).ToString("dd-MM-yyyy") + "</td>" +
                    "<td>" + dr["OrderAmt"].ToString() + "</td>" +
                    "<td>" + dr["OrderGSTAmt"].ToString() + "</td>" +
                    "<td>" + dr["OrderGrandTot"].ToString() + "</td>" +
                    "</tr>"));
                srno += 1;
            }

            PlaceHolder1.Controls.Add(new LiteralControl("</table>"));
            PlaceHolder1.Controls.Add(new LiteralControl("</div>"));

            dr.Close();
            cn.Close();
        }
        
    }
}