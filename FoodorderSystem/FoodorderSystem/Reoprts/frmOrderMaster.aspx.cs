using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace FoodorderSystem.Reoprts
{
    public partial class frmOrderMaster : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            rptOrderMaster ord = new rptOrderMaster();
            CrystalReportViewer1.ReportSource = ord;
        }
    }
}