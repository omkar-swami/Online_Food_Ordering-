using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
namespace FoodorderSystem.Search
{
    public partial class SearchAll : System.Web.UI.Page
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
        public void SetDropDown1()
        {
            cmd = new SqlCommand();
            cmd.Connection = cn;
            cmd.CommandText = "select * from Category";
            dr = cmd.ExecuteReader();
            DropDownList1.DataSource = dr;
            DropDownList1.DataValueField = "cat_id";
            DropDownList1.DataTextField = "cat_nm";
            DropDownList1.DataBind();
            dr.Close();
            DropDownList1.Items.Insert(0, new ListItem("All Products", "0"));
        }
        
        protected void Page_Load(object sender, EventArgs e)
        {
            openconn();
            if (!IsPostBack)
            {
                SetDropDown1();

            }
            cmd = new SqlCommand();
            cmd.Connection = cn;
            cmd.CommandText = "select * from ItemMaster";
            dr = cmd.ExecuteReader();
            string outbox = "<div class='outer-box'>";
            PlaceHolder1.Controls.Add(new LiteralControl(outbox));
            while (dr.Read())
            {
                string data = "<div class='inner-box'>" +
                    "<img src='../Uploads/" + dr["photo"] + "'/>" +
                   "<p class='name'> " + dr["item_nm"] + "</p>" +
                   "<p class='type'> " + dr["item_type"] + "</p>" +
                   "<p class='rate'>Rate : " + dr["rate"] + "</p>" +
                   "<a href='itemDetails.aspx?id="+dr["item_Id"]+"' class='btn-details'>Details</a>" +
                   "</div>";
                PlaceHolder1.Controls.Add(new LiteralControl(data));
            }
            PlaceHolder1.Controls.Add(new LiteralControl("</div>"));
            dr.Close();
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            cmd = new SqlCommand();
            cmd.Connection = cn;
            if (DropDownList1.SelectedValue == "0" && DropDownList2.SelectedValue=="0")
            {
                cmd.CommandText = "select * from ItemMaster";
            }
            else if (DropDownList1.SelectedValue != "0" && DropDownList2.SelectedValue == "0")
            {
                cmd.CommandText = "select * from ItemMaster where cat_id=@cat_id";
                cmd.Parameters.AddWithValue("@cat_id", DropDownList1.SelectedValue);
            }
            else if (DropDownList1.SelectedValue == "0" && DropDownList2.SelectedValue != "0")
            {
                cmd.CommandText = "select * from ItemMaster where item_type=@item_type";
                cmd.Parameters.AddWithValue("@item_type", DropDownList2.SelectedValue);
            }
            else if (DropDownList1.SelectedValue != "0" && DropDownList2.SelectedValue != "0")
            {
                cmd.CommandText = "select * from ItemMaster where cat_id=@cat_id and item_type=@item_type";
                cmd.Parameters.AddWithValue("@cat_id", DropDownList1.SelectedValue);
                cmd.Parameters.AddWithValue("@item_type", DropDownList2.SelectedValue);
            }
            dr = cmd.ExecuteReader();
            PlaceHolder1.Controls.Clear();
            string outbox = "<div class='outer-box'>";
            PlaceHolder1.Controls.Add(new LiteralControl(outbox));

            while (dr.Read())
            {
                string data = "<div class='inner-box'>" +
                    "<img src='../Uploads/" + dr["photo"] + "'/>" +
                   "<p class='name'> " + dr["item_nm"] + "</p>" +
                   "<p class='type'> " + dr["item_type"] + "</p>" +
                   "<p class='rate'>Rate : " + dr["rate"] + "</p>" +
                   "<a href='itemDetails.aspx?id=" + dr["item_Id"] + "' class='btn-details'>Details</a>" +
                   "</div>";
                PlaceHolder1.Controls.Add(new LiteralControl(data));
            }
            PlaceHolder1.Controls.Add(new LiteralControl("</div>"));
        }
    }
}