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
    public partial class Category : System.Web.UI.Page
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
            
            txtnm.Enabled=true;
        }
        public void DisabledText()
        {
            
            txtnm.Enabled = false;
        }
        public void ClearText()
        {
            txtid.Text = "";
            txtnm.Text = "";
        }
        public void SetGrid()
        {
            cmd = new SqlCommand();
            cmd.Connection=cn;
            cmd.CommandText = "select * from Category";
            dr = cmd.ExecuteReader();
            GridView1.DataSource = dr;
            GridView1.DataBind();
            dr.Close();
        }
        public int GetNewId()
        {
            cmd = new SqlCommand();
            cmd.Connection = cn;
            cmd.CommandText = "select max(Cat_Id) from Category";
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
                cmd.CommandText = "insert into Category values(@cat_Id,@cat_nm)";
                cmd.Parameters.AddWithValue("@cat_Id", txtid.Text);
                cmd.Parameters.AddWithValue("@cat_nm", txtnm.Text);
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
                cmd.CommandText = "update Category set cat_nm=@cat_nm where cat_Id=@cat_Id";
                cmd.Parameters.AddWithValue("@cat_Id", txtid.Text);
                cmd.Parameters.AddWithValue("@cat_nm", txtnm.Text);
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
            cmd.CommandText = "delete from Category where cat_Id=@cat_Id";
            cmd.Parameters.AddWithValue("@cat_Id", txtid.Text);
            int x = cmd.ExecuteNonQuery();
            if (x > 0)
                MessageBox.Show("The data is Deleted successfully..!!");
            else
                MessageBox.Show("Deletion failed..!!");
            DisabledText();
            SetGrid();
            ClearText();
            btnNew.Enabled = true;
            btnUpdate.Enabled = false;
            btnDelete.Enabled = false;
        }

        protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {
            txtid.Text = GridView1.SelectedRow.Cells[1].Text;
            txtnm.Text = GridView1.SelectedRow.Cells[2].Text;
            SetGrid();
            btnNew.Enabled = false;
            btnSave.Enabled = false;
            btnUpdate.Enabled = true;
            btnDelete.Enabled = true;
        }

    }
}