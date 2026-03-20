using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Windows.Forms;

namespace FoodorderSystem
{
    public partial class Admin_Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void Button1_Click1(object sender, EventArgs e)
        {
            if (txtemail.Text == "admin@gmail.com" && txtpass.Text == "123")
            {
                MessageBox.Show("Login Successfully");
                Response.Redirect("Admin_dashboard.aspx");

            }
            else
            {
                MessageBox.Show("Email Id and Password are invalid");
            }
        }
    }
}