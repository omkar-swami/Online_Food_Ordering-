using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace FoodorderSystem.Reoprts
{
    public partial class frmCategory : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            rptCategory cat = new rptCategory();
            CrystalReportViewer1.ReportSource = cat;
        }
    }
}