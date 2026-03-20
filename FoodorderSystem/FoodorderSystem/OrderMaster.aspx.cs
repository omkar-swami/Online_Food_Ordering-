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
    public partial class OrderMaster : System.Web.UI.Page
    {
        SqlConnection cn;
        SqlCommand cmd;
        SqlDataReader dr;
        static int flag=0;


        public void openconn()
        {
            cn = new SqlConnection();
            cn.ConnectionString = "Data Source=DESKTOP-PLEAPHM;Initial Catalog=Fooddb;Integrated Security=True";
            cn.Open();
        }
        public void EnabledText()
        {
            
            txtDate.Enabled = true;
            DropDownList1.Enabled = true;
            txtAmt.Enabled = true;
            txtGst.Enabled = true;
            txtTot.Enabled = true;
        }
        public void DisabledText()
        {
            txtDate.Enabled = false;
            DropDownList1.Enabled = false;
            txtAmt.Enabled = false;
            txtGst.Enabled = false;
            txtTot.Enabled = false;
        }
        public void ClearText()
        {
            txtOid.Text = "";
            txtDate.Text = "";
            DropDownList1.SelectedIndex = -1;
            txtAmt.Text = "";
            txtGst.Text = "";
            txtTot.Text = "";
        }
        public void SetGrid()
        {
            cmd = new SqlCommand();
            cmd.Connection = cn;
            cmd.CommandText = "select * from OrderMaster";
            dr = cmd.ExecuteReader();
            GridView1.DataSource = dr;
            GridView1.DataBind();
            dr.Close();

        }
        public int GetNewId()
        {
            cmd = new SqlCommand();
            cmd.Connection = cn;
            cmd.CommandText = "select max(OrderId) from OrderMaster";
            object x = cmd.ExecuteScalar();
            if (Convert.ToString(x) == "")
                return 1;
            else
                return Convert.ToInt32(x) + 1;
        }
        public void SetdropDown()
        {
            cmd = new SqlCommand();
            cmd.Connection = cn;
            cmd.CommandText = "select * from Customer";
            dr = cmd.ExecuteReader();
            DropDownList1.DataSource = dr;
            DropDownList1.DataValueField = "cust_Id";
            DropDownList1.DataTextField = "full_name";  
            DropDownList1.DataBind();
            dr.Close();
         }
        protected void Page_Load(object sender, EventArgs e)
        {
            openconn();
            SetGrid();
            if (!IsPostBack)
            {
                SetdropDown();
            }
        }

        protected void btnNew_Click(object sender, EventArgs e)
        {
            EnabledText();
            btnNew.Enabled = false;
            btnSave.Enabled = true;
            flag = 1;
            txtOid.Text = Convert.ToString(GetNewId());
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (flag == 1)
            {
                cmd = new SqlCommand();
                cmd.Connection = cn;
                cmd.CommandText = "insert into OrderMaster values(@OrderId,@OrderDate,@cust_Id,@OrderAmt,@OrderGSTAmt,@OrderGrandTot)";
                cmd.Parameters.AddWithValue("@OrderId",txtOid.Text);
                cmd.Parameters.AddWithValue("@OrderDate",txtDate.Text);
                cmd.Parameters.AddWithValue("@cust_Id",DropDownList1.SelectedValue);
                cmd.Parameters.AddWithValue("@OrderAmt",txtAmt.Text);
                cmd.Parameters.AddWithValue("@OrderGSTAmt",txtGst.Text);
                cmd.Parameters.AddWithValue("@OrderGrandTot",txtTot.Text);
                int x = cmd.ExecuteNonQuery();
                if (x > 0)
                    MessageBox.Show("The data is inserted successfully..!! ");
                else
                    MessageBox.Show("Insertion is failed..!!");
            }
            else if (flag == 2)
            {
                cmd = new SqlCommand();
                cmd.Connection = cn;
                cmd.CommandText = "update OrderMaster set OrderDate=@OrderDate,cust_Id=@cust_Id,OrderAmt=@OrderAmt,OrderGSTAmt=@OrderGSTAmt,OrderGrandTot=@OrderGrandTot where OrderId=@OrderId";
                cmd.Parameters.AddWithValue("@OrderId", txtOid.Text);
                cmd.Parameters.AddWithValue("@OrderDate", txtDate.Text);
                cmd.Parameters.AddWithValue("@cust_Id", DropDownList1.Text);
                cmd.Parameters.AddWithValue("@OrderAmt", txtAmt.Text);
                cmd.Parameters.AddWithValue("@OrderGSTAmt", txtGst.Text);
                cmd.Parameters.AddWithValue("@OrderGrandTot", txtTot.Text);
                int x = cmd.ExecuteNonQuery();
                if (x > 0)
                    MessageBox.Show("The data is Updated successfully..!! ");
                else
                    MessageBox.Show("Updatetion is failed..!!");
            }
            DisabledText();
            ClearText();
            SetGrid();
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
            cmd.CommandText = "delete from OrderMaster where OrderId=@OrderId";
            cmd.Parameters.AddWithValue("@OrderId", txtOid.Text);
            int x = cmd.ExecuteNonQuery();
            if (x > 0)
                MessageBox.Show("The data is deleted successfully..!!");
            else
                MessageBox.Show("Deletion is failed..!!");

            DisabledText();
            ClearText();
            SetGrid();
            btnNew.Enabled = true;
            btnUpdate.Enabled = false;
            btnDelete.Enabled = false;
        }

        protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {
            txtOid.Text = GridView1.SelectedRow.Cells[1].Text;
            txtDate.Text = GridView1.SelectedRow.Cells[2].Text;
            DropDownList1.SelectedValue = GridView1.SelectedRow.Cells[3].Text;
            txtAmt.Text = GridView1.SelectedRow.Cells[4].Text;
            txtGst.Text = GridView1.SelectedRow.Cells[5].Text;
            txtTot.Text = GridView1.SelectedRow.Cells[6].Text;
          
            btnNew.Enabled = false;
            btnSave.Enabled = false;
            btnUpdate.Enabled = true;
            btnDelete.Enabled = true;
        }

       
    }
}