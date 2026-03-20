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
    public partial class Customer : System.Web.UI.Page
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
        public void EnabledText()
        {
            txtnm.Enabled = true;
            txtno.Enabled = true;
            txtemail.Enabled = true;
            txtaddr.Enabled = true;
            txtpin.Enabled = true;
            txtpass.Enabled = true;
        }
        public void DisabledText()
        {
            txtnm.Enabled = false;
            txtno.Enabled = false;
            txtemail.Enabled = false;
            txtaddr.Enabled = false;
            txtpin.Enabled = false;
            txtpass.Enabled = false;
        }
        public void ClearText()
        {
            txtid.Text = "";
            txtnm.Text = "";
            txtno.Text = "";
            txtemail.Text = "";
            txtaddr.Text = "";
            txtpin.Text = "";
            txtpass.Text = "";
        }
        public void SetGrid()
        {
            cmd = new SqlCommand();
            cmd.Connection = cn;
            cmd.CommandText ="select * from Customer ";
            dr = cmd.ExecuteReader();
            GridView1.DataSource = dr;
            GridView1.DataBind();
            dr.Close();

        }
        public int GetNewId()
        { 
            cmd=new SqlCommand();
            cmd.Connection=cn;
            cmd.CommandText="select max(cust_Id) from Customer";
            object x = cmd.ExecuteScalar();
            if (Convert.ToString(x) == "")
                return 1;
            else
                return Convert.ToInt32(x) + 1;


        }
        protected void Page_Load(object sender, EventArgs e)
        {
            openconn();
            SetGrid();
        }

        protected void btnNew_Click(object sender, EventArgs e)
        {
            EnabledText();
            btnNew.Enabled = false;
            btnSave.Enabled = true;
            flag = 1;
            txtid.Text = Convert.ToString(GetNewId());
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (flag == 1)
            {
                cmd = new SqlCommand();
                cmd.Connection = cn;
                cmd.CommandText = "insert into Customer values(@cust_Id,@full_name,@Contact_No,@Email,@Address,@Pincode,@password)";
                cmd.Parameters.AddWithValue("@cust_Id", txtid.Text);
                cmd.Parameters.AddWithValue("@full_name", txtnm.Text);
                cmd.Parameters.AddWithValue("@Contact_No", txtno.Text);
                cmd.Parameters.AddWithValue("@Email", txtemail.Text);
                cmd.Parameters.AddWithValue("@Address", txtaddr.Text);
                cmd.Parameters.AddWithValue("@Pincode", txtpin.Text);
                cmd.Parameters.AddWithValue("@password", txtpass.Text);

                int x = cmd.ExecuteNonQuery();
                if (x > 0)
                    MessageBox.Show("The data is Inserted successfully...!!");
                else
                    MessageBox.Show("Insertion is failed..!!");
            }
            else if (flag == 2)
            {
                cmd = new SqlCommand();
                cmd.Connection = cn;
                cmd.CommandText = "update Customer set full_name=@full_name, Contact_No=@Contact_No,Email=@Email,Address=@Address,Pincode=@Pincode,password=@password where cust_Id=@cust_Id";
                cmd.Parameters.AddWithValue("@cust_Id", txtid.Text);
                cmd.Parameters.AddWithValue("@full_name", txtnm.Text);
                cmd.Parameters.AddWithValue("@Contact_No", txtno.Text);
                cmd.Parameters.AddWithValue("@Email", txtemail.Text);
                cmd.Parameters.AddWithValue("@Address", txtaddr.Text);
                cmd.Parameters.AddWithValue("@Pincode", txtpin.Text);
                cmd.Parameters.AddWithValue("@password", txtpass.Text);
                int x = cmd.ExecuteNonQuery();
                if (x > 0)
                    MessageBox.Show("The data is Updated successfully..!!");
                else
                    MessageBox.Show("Updatation failed..!!");
            }
            DisabledText();
            SetGrid();
            ClearText();
            btnSave.Enabled = false;
            btnNew.Enabled = true;
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            EnabledText();
            btnSave.Enabled = true;
            btnUpdate.Enabled = false;
            btnDelete.Enabled = false;
            flag = 2;
        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            cmd = new SqlCommand();
            cmd.Connection = cn;
            cmd.CommandText = "delete from Customer where cust_Id=@cust_Id";
            cmd.Parameters.AddWithValue("@cust_Id", txtid.Text);
            int x = cmd.ExecuteNonQuery();
            if (x > 0)
                MessageBox.Show("The data is deleted successfully..!!");
            else
                MessageBox.Show("Deletion is failed..!!");
            
            DisabledText();
            SetGrid();
            ClearText();
            btnUpdate.Enabled = false;
            btnDelete.Enabled = false;
            btnNew.Enabled = true;                
        }

        protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {
            txtid.Text = GridView1.SelectedRow.Cells[1].Text;
            txtnm.Text = GridView1.SelectedRow.Cells[2].Text;
            txtno.Text = GridView1.SelectedRow.Cells[3].Text;
            txtemail.Text = GridView1.SelectedRow.Cells[4].Text;
            txtaddr.Text = GridView1.SelectedRow.Cells[5].Text;
            txtpin.Text = GridView1.SelectedRow.Cells[6].Text;
            txtpass.Text = GridView1.SelectedRow.Cells[7].Text;
            btnNew.Enabled = false;
            btnSave.Enabled = false; 
            btnUpdate.Enabled = true;
            btnDelete.Enabled = true;
        }      
    }
}