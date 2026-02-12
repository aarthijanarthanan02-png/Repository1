using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class myclaims : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        // Any additional logic you might want to include on page load
    }

    protected void DataList1_ItemCommand(object source, DataListCommandEventArgs e)
    {
        if (e.CommandName == "viewdetail")
        {
            Response.Redirect("Viewpic.aspx?id=" + e.CommandArgument.ToString());
        }
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        // Get the ImagePath from the clicked button
        Button btn = (Button)sender;
        string imagePath = btn.CommandArgument;

        // Redirect to Viewpic.aspx with the ImagePath as a query parameter
        Response.Redirect("Viewpic.aspx?id=" + Server.UrlEncode(imagePath));
    }

}
