using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace FoodorderSystem.Reoprts
{
    public partial class frmDateWisePayment : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnShow_Click(object sender, EventArgs e)
        {
            rptPayment pay = new rptPayment();
            pay.RecordSelectionFormula = "{Payment.payDate}>=('" + fdate.Text + "') and {Payment.payDate}<=('" + tdate.Text + "')";
            CrystalReportViewer1.ReportSource = pay;
        }
    }
}