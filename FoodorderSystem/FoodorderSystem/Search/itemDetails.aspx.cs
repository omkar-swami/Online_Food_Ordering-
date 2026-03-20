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
    public partial class itemDetails : System.Web.UI.Page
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
         static String item_Id;
        protected void Page_Load(object sender, EventArgs e)
        {
            item_Id = Request.QueryString["id"];
            if (item_Id == null)
            {
                Response.Redirect("../Search/SearchAll.aspx");
            }
            openconn();
            cmd = new SqlCommand();
            cmd.Connection = cn;
            cmd.CommandText = "select item_Id,item_nm,cat_nm,rate,photo,item_type,description from ItemMaster,Category where ItemMaster.cat_id=Category.cat_id and item_Id=@item_Id";
            cmd.Parameters.AddWithValue("@item_Id", item_Id);
            dr = cmd.ExecuteReader();
            PlaceHolder1.Controls.Add(new LiteralControl("<div class='main-box'>"));

            if (dr.Read())
            {
                string data =
                "<div class='info-section'>" +
                    "<h1 class='welcome'>Welcome to Just It...!!!</h1>" +
                    "<h2 class='title'>Item Detail</h2>" +

                    "<p class='name'>" + dr["item_nm"] + "</p>" +
                    "<p><span>Category:</span> " + dr["cat_nm"] + "</p>" +
                    "<p><span>Rate:</span> ₹ " + dr["rate"] + "</p>" +
                    "<p><span>Type:</span> " + dr["item_type"] + "</p>" +
                    "<p class='description'><span>Description:</span> " + dr["description"] + "</p>" +
                "</div>" +

                "<div class='img-section'>" +
                    "<img class='product-img' src='../Uploads/" + dr["photo"] + "' />" +
                "</div>";

                PlaceHolder1.Controls.Add(new LiteralControl(data));
                PlaceHolder1.Controls.Add(new LiteralControl("</div>"));
            }

            cmd.Parameters.Clear();
            dr.Close();
           

        }

        protected void btnAddTocart_Click(object sender, EventArgs e)
        {
            ArrayList item_Idlist;
            ArrayList itemNmList;
            ArrayList rateList;
            ArrayList qtylist;
            ArrayList totallist;
            ArrayList photolist;
            ArrayList OrderAmt;

            if(Session["item_Idlist"]!=null){
                item_Idlist=(ArrayList)Session["item_Idlist"];
                itemNmList=(ArrayList)Session["itemNmList"];
                rateList = (ArrayList)Session["rateList"];
                qtylist = (ArrayList)Session["qtylist"];
                totallist = (ArrayList)Session["totallist"];
                photolist = (ArrayList)Session["photolist"];
                OrderAmt = (ArrayList)Session["OrderAmt"];
                
            }
            else{
                item_Idlist=new ArrayList();
                itemNmList = new ArrayList();
                rateList = new ArrayList();
                qtylist = new ArrayList();
                totallist = new ArrayList();
                photolist = new ArrayList();
                OrderAmt = new ArrayList();
                
            }
            cmd.CommandText = "select * from  ItemMaster where item_Id=@item_Id";
            cmd.Parameters.AddWithValue("@item_Id",item_Id);
            dr=cmd.ExecuteReader();
            if (dr.Read())
            {
                item_Idlist.Add(item_Id);
                itemNmList.Add(dr["item_nm"]);
                rateList.Add(dr["rate"]);
                qtylist.Add(txtQty.Text);
                int t=Convert.ToInt32(dr["rate"])*Convert.ToInt32(txtQty.Text);
                totallist.Add(t);
                photolist.Add(dr["photo"]);
                double amt = Convert.ToInt32(t);
                OrderAmt.Add(amt);
                
                Session["item_Idlist"] = item_Idlist;
                Session["photolist"]=photolist;
                Session["itemNmList"] = itemNmList;
                Session["rateList"] = rateList;
                Session["qtylist"] = qtylist;
                Session["totallist"] = totallist;
                Session["OrderAmt"] = OrderAmt;
                

                MessageBox.Show("item Added to cart");
                Response.Redirect("../Search/ShowCart.aspx");

            }
            dr.Close();
            
        }
    }
}