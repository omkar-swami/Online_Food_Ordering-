using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace FoodorderSystem.Reoprts
{
    public partial class frmPayment : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            rptPayment pay = new rptPayment();
            CrystalReportViewer1.ReportSource = pay;

        }
    }
}