using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace FoodorderSystem.Reoprts
{
    public partial class frmOderMasterWisePayment : System.Web.UI.Page
    {
        SqlConnection cn;
        SqlCommand cmd;
        SqlDataReader dr;

        public void openconn()
        {
            cn = new SqlConnection();
            cn.ConnectionString = "Data Source=LAPTOP-KL2JJKHK\\SQLEXPRESS;Initial Catalog=Fooddb;Integrated Security=True";
            cn.Open();
        }
        public void SetDropDown()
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
        protected void Page_Load(object sender, EventArgs e)
        {
            openconn();

            if (!IsPostBack)
            {
                SetDropDown();
            }
        }

        protected void btnShow_Click(object sender, EventArgs e)
        {
            rptPayment pay = new rptPayment();
            pay.RecordSelectionFormula = "{Payment.OrderId}=" + DropDownList1.Text;
            CrystalReportViewer1.ReportSource = pay;
        }
    }
}