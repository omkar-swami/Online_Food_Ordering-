using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace FoodorderSystem.Reoprts
{
    public partial class frmDateWiseOrderMaster : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            rptOrderMaster ord = new rptOrderMaster();
            ord.RecordSelectionFormula = "{OrderMaster.OrderDate}>=('" + fdate.Text + "') and {OrderMaster.OrderDate}<=('" + tdate.Text + "')";           
            CrystalReportViewer1.ReportSource = ord;

        }
    }
}