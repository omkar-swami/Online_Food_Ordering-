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
    public partial class ItemMaster : System.Web.UI.Page
    {
        SqlConnection cn;
        SqlCommand cmd;
        SqlDataReader dr;
        static int flag = 0;
        static string filenm = null;


        public void openconn()
        {
            cn = new SqlConnection();
            cn.ConnectionString = "Data Source=DESKTOP-PLEAPHM;Initial Catalog=Fooddb;Integrated Security=True";
            cn.Open();
        }
        public void EnabledText()
        {
            txtnm.Enabled = true;
            DropDownList1.Enabled = true;
            txtrate.Enabled = true;
            FileUpload1.Enabled = true;
            DropDownList2.Enabled = true;
            txtdesc.Enabled = true;
        }
        public void DisabledText()
        {
            txtnm.Enabled = false;
            DropDownList1.Enabled = false;
            txtrate.Enabled = false;
            FileUpload1.Enabled = false;
            DropDownList2.Enabled = false;
            txtdesc.Enabled = false;
        }
        public void ClearText()
        {
            txtid.Text = "";
            txtnm.Text = "";
            DropDownList1.SelectedIndex = -1;
            txtrate.Text = "";
            Image1.ImageUrl = "";
            DropDownList2.SelectedIndex = -1;
            txtdesc.Text = "";
            filenm = null;

        }
        public void SetGrid()
        {
            cmd = new SqlCommand();
            cmd.Connection = cn;
            cmd.CommandText = "select * from ItemMaster";
            dr = cmd.ExecuteReader();
            GridView1.DataSource = dr;
            GridView1.DataBind();
            dr.Close();

        }
        public int GetNewId()
        {
            cmd = new SqlCommand();
            cmd.Connection = cn;
            cmd.CommandText = "select  max(item_Id) from ItemMaster";
            object x = cmd.ExecuteScalar();
            if (Convert.ToString(x) == "")
                return 1;
            else
                return Convert.ToInt32(x) + 1;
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
        }
        
        protected void Page_Load(object sender, EventArgs e)
        {
            openconn();
            SetGrid();
            if (!IsPostBack)
            {
                SetDropDown1();
                
            }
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
                cmd.CommandText = "insert into ItemMaster values(@item_Id,@item_nm,@cat_id,@rate,@photo,@item_type,@description)";
                 cmd.Parameters.AddWithValue("@item_Id",txtid.Text);
                 cmd.Parameters.AddWithValue("@item_nm",txtnm.Text);
                 cmd.Parameters.AddWithValue("@cat_id",DropDownList1.Text);
                 cmd.Parameters.AddWithValue("@rate",txtrate.Text);
                 cmd.Parameters.AddWithValue("@photo", filenm);
                 cmd.Parameters.AddWithValue("@item_type", DropDownList2.Text);
                 cmd.Parameters.AddWithValue("@description", txtdesc.Text);
                 int x = cmd.ExecuteNonQuery();
                 if (x > 0)
                     MessageBox.Show("The data is Inserted successfully..!!");
                 else
                     MessageBox.Show("Insertion is failed..!!");
            }
            else if (flag == 2)
            {
                cmd = new SqlCommand();
                cmd.Connection = cn;
                cmd.CommandText = "update ItemMaster set item_nm=@item_nm,cat_id=@cat_id,rate=@rate,photo=@photo,item_type=@item_type,description=@description where item_Id=@item_Id ";
                cmd.Parameters.AddWithValue("@item_Id", txtid.Text);
                cmd.Parameters.AddWithValue("@item_nm", txtnm.Text);
                cmd.Parameters.AddWithValue("@cat_id", DropDownList1.Text);
                cmd.Parameters.AddWithValue("@rate", txtrate.Text);
                cmd.Parameters.AddWithValue("@photo", filenm);
                cmd.Parameters.AddWithValue("@item_type", DropDownList2.Text);
                cmd.Parameters.AddWithValue("@description", txtdesc.Text);
                int x = cmd.ExecuteNonQuery();
                if (x > 0)
                    MessageBox.Show("The data is Updated successfully..!!");
                else
                    MessageBox.Show("Updatation is failed..!!");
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
            cmd.CommandText = "delete from ItemMaster where item_Id=@item_Id";
            cmd.Parameters.AddWithValue("@item_Id", txtid.Text);
            int x = cmd.ExecuteNonQuery();
            if (x > 0)
                MessageBox.Show("The vdata is Deleted successfully..!!");
            else
                MessageBox.Show("Deletion is failed..!!");
            DisabledText();
            ClearText();
            SetGrid();
            btnNew.Enabled = true;
            btnUpdate.Enabled = false;
            btnDelete.Enabled = false;
        }

        
        protected void GridView1_SelectedIndexChanged1(object sender, EventArgs e)
        {
            txtid.Text = GridView1.SelectedRow.Cells[1].Text;
            txtnm.Text = GridView1.SelectedRow.Cells[2].Text;
            DropDownList1.SelectedValue = GridView1.SelectedRow.Cells[3].Text;
            txtrate.Text = GridView1.SelectedRow.Cells[4].Text;
            filenm = GridView1.SelectedRow.Cells[5].Text;
            DropDownList2.SelectedValue = GridView1.SelectedRow.Cells[6].Text;
            txtdesc.Text = GridView1.SelectedRow.Cells[7].Text;

            btnNew.Enabled = false;
            btnSave.Enabled = false;
            btnUpdate.Enabled = true;
            btnDelete.Enabled = true;
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            if (FileUpload1.HasFile == true)
            {
                string basedir = Server.MapPath("~/Uploads/");
                filenm = FileUpload1.FileName;
                FileUpload1.SaveAs(basedir + FileUpload1.FileName);
                Image1.ImageUrl = "~/Uploads/" + FileUpload1.FileName;
               
            }
            else
            {
                MessageBox.Show("You must select photos");
            }
        }

       

       
        
    }
}