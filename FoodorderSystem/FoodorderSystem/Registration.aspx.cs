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
    public partial class Resistration : System.Web.UI.Page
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
        public void EnabledText()
        {
            txtname.Enabled = true;
            txtcontact.Enabled = true;
            txtemail.Enabled = true;
            txtaddress.Enabled = true;
            txtpincode.Enabled = true;
            txtpass.Enabled = true;
        }
        public void DisabledText()
        {
            txtname.Enabled = false;
            txtcontact.Enabled = false;
            txtemail.Enabled = false;
            txtaddress.Enabled = false;
            txtpincode.Enabled = false;
            txtpass.Enabled = false;
        }
        public void ClearText()
        {
            
            txtname.Text = "";
            txtcontact.Text = "";
            txtemail.Text = "";
            txtaddress.Text = "";
            txtpincode.Text = "";
            txtpass.Text = "";
        }
        public int GetNewId()
        {
            cmd = new SqlCommand();
            cmd.Connection = cn;
            cmd.CommandText = "select max(cust_Id) from Customer";
            object x = cmd.ExecuteScalar();
            if (Convert.ToString(x) == "")
                return 1;
            else
                return Convert.ToInt32(x) + 1;


        }
        protected void Page_Load(object sender, EventArgs e)
        {
           
        }

        protected void btnregister_Click(object sender, EventArgs e)
        {
            openconn();
            cmd = new SqlCommand();
            cmd.Connection = cn;
            int cust_id = GetNewId();
            cmd.CommandText = "insert into Customer values(@cust_Id,@full_name,@Contact_No,@Email,@Address,@Pincode,@password)";
            cmd.Parameters.AddWithValue("@cust_Id",cust_id);
            cmd.Parameters.AddWithValue("@full_name", txtname.Text);
            cmd.Parameters.AddWithValue("@Contact_No", txtcontact.Text);
            cmd.Parameters.AddWithValue("@Email", txtemail.Text);
            cmd.Parameters.AddWithValue("@Address", txtaddress.Text);
            cmd.Parameters.AddWithValue("@Pincode", txtpincode.Text);
            cmd.Parameters.AddWithValue("@password", txtpass.Text);
            int x = cmd.ExecuteNonQuery();
            if (x > 0)
            {
                Session["cust_id"] = cust_id;
                Session["full_name"] = txtname.Text;
                Session["cust_login"] = "True";
                MessageBox.Show("Register successfully !");
                Response.Redirect("/User_Login.aspx");
            }
            else

                MessageBox.Show("Register not successfully");
        }
    }
}