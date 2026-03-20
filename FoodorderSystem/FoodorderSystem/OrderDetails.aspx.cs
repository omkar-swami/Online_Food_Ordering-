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
    public partial class OrderDetails : System.Web.UI.Page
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
            
            DropDownList1.Enabled = true;
            DropDownList2.Enabled = true;
            txtRate.Enabled = true;
            txtQty.Enabled = true;
            txtAmt.Enabled = true;
            
        }
        public void DisabledText()
        {
            DropDownList1.Enabled = false;
            DropDownList2.Enabled = false;
            txtRate.Enabled = false;
            txtQty.Enabled = false;
            txtAmt.Enabled = false;
        }
        public void ClearText()
        {
            txtDid.Text = "";
            DropDownList1.SelectedIndex = -1;
            DropDownList2.SelectedIndex = -1;
            txtRate.Text = "";
            txtQty.Text = "";
            txtAmt.Text = "";

        }
        public void SetGrid()
        {
            cmd = new SqlCommand();
            cmd.Connection = cn;
            cmd.CommandText = "select * from OrderDetails";
            dr = cmd.ExecuteReader();
            GridView1.DataSource =dr;
            GridView1.DataBind();
            dr.Close();
        }
        public void SetDropDown1()
        {
            cmd = new SqlCommand();
            cmd.Connection = cn;
            cmd.CommandText = "select * from OrderMaster";
            dr = cmd.ExecuteReader();
            DropDownList1.DataSource = dr;
            DropDownList1.DataValueField = "OrderId";
            DropDownList1.DataTextField = "OrderId";
            DropDownList1.DataBind();          
            dr.Close();
        }
        public void SetDropDown2()
        {
            cmd = new SqlCommand();
            cmd.Connection = cn;
            cmd.CommandText = "select * from ItemMaster";
            dr = cmd.ExecuteReader();
            DropDownList2.DataSource = dr;
            DropDownList2.DataValueField = "item_Id";
            DropDownList2.DataTextField = "item_nm";
            DropDownList2.DataBind();
            dr.Close();
        }
        public int GetNewId()
        {
            cmd = new SqlCommand();
            cmd.Connection = cn;
            cmd.CommandText = "select max(OrderDetId) from OrderDetails";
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
            if (!IsPostBack)
            {
                SetDropDown1();
                SetDropDown2();
            }
        }

        protected void btnNew_Click(object sender, EventArgs e)
        {
            EnabledText();
            btnNew.Enabled = false;
            btnSave.Enabled = true;
            flag = 1;
            txtDid.Text = Convert.ToString(GetNewId());
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (flag == 1)
            {
                cmd = new SqlCommand();
                cmd.Connection = cn;
                cmd.CommandText = "insert into OrderDetails values(@OrderDetId,@OrderId,@item_id,@item_Rate,@item_Qty,@item_Amt)";
                cmd.Parameters.AddWithValue("@OrderDetId", txtDid.Text);
                cmd.Parameters.AddWithValue("@OrderId",DropDownList1.Text);
                cmd.Parameters.AddWithValue("@item_id", DropDownList2.Text);
                cmd.Parameters.AddWithValue("@item_Rate",txtRate .Text);
                cmd.Parameters.AddWithValue("@item_Qty",txtQty .Text);
                cmd.Parameters.AddWithValue("@item_Amt", txtAmt.Text);
                int x = cmd.ExecuteNonQuery();
                if (x > 0)
                    MessageBox.Show("The data is Inserted successfully..!!");
                else
                    MessageBox.Show("Insertion failed..!");
            }
            else if (flag == 2)
            {
                cmd = new SqlCommand();
                cmd.Connection = cn;
                cmd.CommandText = "update OrderDetails set OrderId=@OrderId,item_id=@item_id,item_Rate=@item_Rate,item_Qty=@item_Qty,item_Amt=@item_Amt where OrderDetId=@OrderDetId";
                cmd.Parameters.AddWithValue("@OrderDetId", txtDid.Text);
                cmd.Parameters.AddWithValue("@OrderId", DropDownList1.Text);
                cmd.Parameters.AddWithValue("@item_id", DropDownList2.Text);
                cmd.Parameters.AddWithValue("@item_Rate",txtRate.Text);
                cmd.Parameters.AddWithValue("@item_Qty",txtQty.Text);
                cmd.Parameters.AddWithValue("@item_Amt",txtAmt.Text);
                int x = cmd.ExecuteNonQuery();

                if (x > 0)
                    MessageBox.Show("The data is Updated Successfully..!!");
                else
                    MessageBox.Show("Updatation failed..!");
            }
            DisabledText();
            SetGrid();
            ClearText();
            btnNew.Enabled = true;
            btnSave.Enabled = false;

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
            cmd.CommandText = "delete from OrderDetails where OrderDetId=@OrderDetId";
            cmd.Parameters.AddWithValue("@OrderDetId", txtDid.Text);
            int x = cmd.ExecuteNonQuery();
            if (x > 0)
                MessageBox.Show("The data is Deleted successfully");
            else
                MessageBox.Show("Deletion is failed..!!");
            
            DisabledText();
            SetGrid();
            ClearText();
            btnNew.Enabled = true;
            btnUpdate.Enabled=false;
            btnDelete.Enabled=false;

        }

        protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {
            txtDid.Text = GridView1.SelectedRow.Cells[1].Text;
            DropDownList1.SelectedValue = GridView1.SelectedRow.Cells[2].Text;
            DropDownList2.SelectedValue = GridView1.SelectedRow.Cells[3].Text;
            txtRate.Text = GridView1.SelectedRow.Cells[4].Text;
            txtQty.Text = GridView1.SelectedRow.Cells[5].Text;
            txtAmt.Text = GridView1.SelectedRow.Cells[6].Text;

            btnNew.Enabled = false;
            btnSave.Enabled = false;
            btnUpdate.Enabled = true;
            btnDelete.Enabled = true;
        }

    }
}