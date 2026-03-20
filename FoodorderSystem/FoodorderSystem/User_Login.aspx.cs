using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Windows.Forms;
namespace FoodorderSystem
{
    public partial class User_Login : System.Web.UI.Page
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

        }

        

        protected void Button1_Click1(object sender, EventArgs e)
        {
            openconn();
            cmd = new SqlCommand();
            cmd.Connection = cn;
            cmd.CommandText = "select * from Customer where Email=@email and password=@cust_pass";
            cmd.Parameters.AddWithValue("@email", txtemail.Text);
            cmd.Parameters.AddWithValue("@cust_pass", txtpass.Text);
            dr = cmd.ExecuteReader();
            if (dr.Read())
            {

                Session["cust_id"] = dr["cust_id"].ToString();
                Session["full_name"] = dr["full_name"].ToString();
                Session["cust_login"] = "True";
                MessageBox.Show("Login Successfully");
                Response.Redirect("CustomerDashboard.aspx");
            }
            else
            {
                MessageBox.Show("Email Id and Password are invalid");
            }
        }
    }
}