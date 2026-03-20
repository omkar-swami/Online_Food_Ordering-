using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace FoodorderSystem.Search
{
    public partial class Checkout : System.Web.UI.Page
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

            if (!IsPostBack)
            {
                txtdate.Text = DateTime.Now.ToString("yyyy-MM-dd");
                //  Customer Details 
                if (Session["cust_id"] != null)
                {
                    cmd = new SqlCommand();
                    cmd.Connection = cn;
                    cmd.CommandText = "select * from Customer where cust_Id=@cust_id";
                    cmd.Parameters.AddWithValue("@cust_id", Session["cust_id"]);
                    dr = cmd.ExecuteReader();

                    txtcust_id.Text = Session["cust_id"].ToString();

                    if (dr.Read())
                    {
                        txtcust_Nm.Text = dr["full_name"].ToString();
                        txtphone.Text = dr["Contact_No"].ToString();
                        txtemail.Text = dr["Email"].ToString();
                        txtaddress.Text = dr["Address"].ToString() + " " + dr["Pincode"].ToString();
                    }
                    dr.Close();
                }
                //Amount Details
                if (Session["OrderId"] != null)
                {
                    cmd = new SqlCommand();
                    cmd.Connection = cn;
                    cmd.CommandText = "select * from OrderMaster where OrderId=@OrderId";
                    cmd.Parameters.AddWithValue("@OrderId", Session["OrderId"]);
                    dr = cmd.ExecuteReader();

                    

                    if (dr.Read())
                    {

                        txtOAmt.Text = dr["OrderAmt"].ToString();
                        txtGSTAmt.Text = dr["OrderGSTAmt"].ToString();
                        txtGrandTot.Text = dr["OrderGrandTot"].ToString();

                    }
                    txtitems.Text = Session["NumberofItems"].ToString();

                }

            }
        }
        public int GetNewId()
        {
            cmd = new SqlCommand();
            cmd.Connection = cn;
            cmd.CommandText = "select max(payId) from Payment";
            object x = cmd.ExecuteScalar();
            if (Convert.ToString(x) == "")
                return 1;
            else
                return Convert.ToInt32(x) + 1;
        }

        protected void btnsubmit_Click(object sender, EventArgs e)
        {
            openconn();

            int payId = GetNewId();   // auto generated id
            int cust_id = 0;
            if (Session["cust_id"] != null)
            {
                cust_id = Convert.ToInt32(Session["cust_id"]);
            }
            cmd = new SqlCommand();
            cmd.Connection = cn;
            cmd.CommandText = "insert into Payment values(@payId,@payDate,@OrderId,@Pay_Amount)";

            cmd.Parameters.AddWithValue("@payId", payId);
            cmd.Parameters.AddWithValue("@payDate", txtdate.Text);
            cmd.Parameters.AddWithValue("@OrderId", Session["OrderId"]);
            cmd.Parameters.AddWithValue("@Pay_Amount", txtGrandTot.Text);
           
            int x = cmd.ExecuteNonQuery();
            Session["payId"] = payId.ToString();
            Session["pay_date"] = txtdate.Text.ToString();
            Response.Redirect("/Search/Invoice.aspx");

        }

     
    }
}