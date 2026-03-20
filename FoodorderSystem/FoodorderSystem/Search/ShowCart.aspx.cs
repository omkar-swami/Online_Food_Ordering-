using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Collections;
using System.Windows.Forms;
namespace FoodorderSystem.Search
{
    public partial class ShowCart : System.Web.UI.Page
    {
        SqlConnection cn;
        SqlCommand cmd;
        SqlDataReader dr;



        public void openconn()
        {
            cn = new SqlConnection();
            cn.ConnectionString = "Data Source=DESKTOP-PLEAPHM;Initial Catalog=Fooddb;Integrated Security=True";
            cn.Open();
        }
        protected void Page_Load(object sender, EventArgs e)
        {
            openconn();

            ArrayList item_Idlist;
            ArrayList itemNmList;
            ArrayList rateList;
            ArrayList qtylist;
            ArrayList totallist;
            ArrayList photolist;
            ArrayList OrderAmt;
            Date.Text = DateTime.Now.ToString("yyyy-MM-dd");

            if (Session["item_Idlist"] != null)
            {
                int total=0, GSTAmount=0, GrandTotal=0;
                item_Idlist = (ArrayList)Session["item_Idlist"];
                itemNmList = (ArrayList)Session["itemNmList"];
                rateList = (ArrayList)Session["rateList"];
                qtylist = (ArrayList)Session["qtylist"];
                totallist = (ArrayList)Session["totallist"];
                photolist = (ArrayList)Session["photolist"];
                OrderAmt = (ArrayList)Session["OrderAmt"];
                int srno=1;
                PlaceHolder1.Controls.Add(new LiteralControl("<div class='mybox'> <h1>My Cart</h1>"+
                " <table class ='cart-table'><tr><th>Sr No</th><th>photo</th><th>Name</th><th>rate</th><th>Qty</th><th>total</th><th>Remove</th></tr>"));
                for (int i = 0; i < item_Idlist.Count; i++)
                {
                    string data =

                    "<tr>" +
                    "<td>" + srno + "</td>" +
                    "<td>" + "<img class = 'cart-img 'src='../Uploads/" + photolist[i] + "' height='100px'/>" + "</td>" +
                    "<td>" + itemNmList[i] + "</td>" +
                    "<td>" + rateList[i] + "</td>" +
                     "<td>" + qtylist[i] + "</td>" +
                     "<td>" + totallist[i] + "</td>" +
                     "<td><a class='Remove-btn' href='Cancel_item.aspx?id=" + i + "' >Remove</a></td>" +
                     
                    "</tr>"; 
                     
                     total = total +Convert.ToInt32( totallist[i]);


                            PlaceHolder1.Controls.Add(new LiteralControl(data));
                    srno = srno + 1;

                 
                }
                GSTAmount=total*5/100;
                GrandTotal=total+GSTAmount;
             
                string totalsection = "</table><div class='total-section'>" +
                                     "<p>Total : "+total+"</p>"+
                                     "<p>GSTAmount : "+GSTAmount+"</p>"+
                                      "<p>GrandTotal : "+GrandTotal+"</p>"+
                                      "</div>";
                
                PlaceHolder1.Controls.Add(new LiteralControl(totalsection));
                PlaceHolder1.Controls.Add(new LiteralControl("</div>"));
                
                
            }
            else
            {
                PlaceHolder1.Controls.Add(new LiteralControl("<h1>The Cart Is Empty</h1>"));

            }
            

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            Response.Redirect("../Search/SearchAll.aspx");
        }
        int Total = 0;
        int GSTamt = 0;
        int grandtotal = 0;
        public int GetNewOrderId()
        {
            cmd = new SqlCommand();
            cmd.Connection = cn;
            cmd.CommandText = "select max(OrderId)from OrderMaster";
            object x = cmd.ExecuteScalar();
            if (Convert.ToString(x) == "")
                return 1;
            else
                return Convert.ToInt32(x) + 1;
        }    //end



        //outwordDetails start

        public int GetNewOrderDetId()
        {
            cmd = new SqlCommand();
            cmd.Connection = cn;
            cmd.CommandText = "select max(OrderDetId)from OrderDetails";
            object x = cmd.ExecuteScalar();
            if (Convert.ToString(x) == "")
                return 1;
            else
                return Convert.ToInt32(x) + 1;
        }   //end

        protected void Button2_Click(object sender, EventArgs e)
        {
            ArrayList item_Idlist = (ArrayList)Session["item_Idlist"];
            ArrayList  itemNmList = (ArrayList)Session["itemNmList"];
            ArrayList rateList = (ArrayList)Session["rateList"];
            ArrayList  qtylist = (ArrayList)Session["qtylist"];
            ArrayList  totallist = (ArrayList)Session["totallist"];
            ArrayList photolist = (ArrayList)Session["photolist"];
          
            Total = 0;
            for (int i = 0; i < rateList.Count; i++)
            {
                int rate = Convert.ToInt32(rateList[i]);
                int qty = Convert.ToInt32(qtylist[i]);
                Total += rate * qty;
            }
            GSTamt = (Total * 5) / 100;
            grandtotal = Total + GSTamt;
            int OrderId = GetNewOrderId();
            Session["OrderId"] = OrderId.ToString();
            Session["NumberofItems"] = item_Idlist.Count;
            int cust_id = 0;

            if (Session["cust_id"] != null)
            {
                cust_id = Convert.ToInt32(Session["cust_id"]);
            }
            cmd.Connection = cn;
            cmd.CommandText = "insert into OrderMaster values(@OrderId,@OrderDate,@cust_Id,@OrderAmt,@OrderGSTAmt,@OrderGrandTot)";
            cmd.Parameters.AddWithValue("@OrderId", OrderId);
            cmd.Parameters.AddWithValue("@OrderDate", Date.Text);
            cmd.Parameters.AddWithValue("@cust_id", cust_id);
            cmd.Parameters.AddWithValue("@OrderAmt", Total);
            cmd.Parameters.AddWithValue("@OrderGSTAmt", GSTamt);
            cmd.Parameters.AddWithValue("@OrderGrandTot", grandtotal);
            int x = cmd.ExecuteNonQuery();
            for (int i = 0; i < item_Idlist.Count; i++)
            {
                int OrderDetId = GetNewOrderDetId();
                string item_id = item_Idlist[i].ToString();
                int item_rate = Convert.ToInt32(rateList[i]);
                int item_Qty = Convert.ToInt32(qtylist[i]);
                int item_Amt = item_rate * item_Qty;
                cmd = new SqlCommand();
                cmd.Connection = cn;
                cmd.CommandText = "insert into OrderDetails values(@OrderDetId,@OrderId,@item_id,@item_Rate,@item_Qty,@item_Amt)";
                cmd.Parameters.AddWithValue("@OrderDetId", OrderDetId);
                cmd.Parameters.AddWithValue("@OrderId", OrderId);
                cmd.Parameters.AddWithValue("@item_id", item_id);
                cmd.Parameters.AddWithValue("@item_Rate",item_rate);
                cmd.Parameters.AddWithValue("@item_Qty", item_Qty);
                cmd.Parameters.AddWithValue("@item_Amt", item_Amt);
                int t = cmd.ExecuteNonQuery();

            }
            MessageBox.Show("Get start to purchase..!");
            Response.Redirect("/Search/Checkout.aspx");
        }

       
    }
}