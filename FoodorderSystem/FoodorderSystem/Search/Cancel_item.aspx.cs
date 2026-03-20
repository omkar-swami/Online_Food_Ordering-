using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Collections;

namespace FoodorderSystem.Search
{
    public partial class Cancel_item : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            ArrayList item_Idlist;
            ArrayList itemNmList;
            ArrayList rateList;
            ArrayList qtylist;
            ArrayList totallist;
            ArrayList photolist;
            ArrayList OrderAmt;
            item_Idlist = (ArrayList)Session["item_Idlist"];
            itemNmList = (ArrayList)Session["itemNmList"];
            rateList = (ArrayList)Session["rateList"];
            qtylist = (ArrayList)Session["qtylist"];
            totallist = (ArrayList)Session["totallist"];
            photolist = (ArrayList)Session["photolist"];
            OrderAmt = (ArrayList)Session["OrderAmt"];
            if (Request.QueryString.ToString() != null)
            {
                int id = Convert.ToInt32(Request.QueryString["id"]);

                item_Idlist.RemoveAt(id);
                itemNmList.RemoveAt(id);
                rateList.RemoveAt(id);
                qtylist.RemoveAt(id);
                totallist.RemoveAt(id);
                photolist.RemoveAt(id);
                OrderAmt.RemoveAt(id);

            }
            Response.Redirect("ShowCart.aspx");
            

        }
    }
}