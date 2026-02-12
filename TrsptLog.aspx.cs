using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

public partial class TrsptLog : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(@"Data Source=.\SQLEXPRESS;AttachDbFilename=|DataDirectory|\LostAndFound.mdf;Integrated Security=True;User Instance=True");
    protected void Button1_Click(object sender, EventArgs e)
    {

    }
    protected void Button1_Click1(object sender, EventArgs e)
    {
        string check = "select count(*) from [reg] where fname='" + TextBox1.Text + "' and password='" + TextBox2.Text + "'";
        SqlCommand com = new SqlCommand(check, con);
        con.Open();
        int temp = Convert.ToInt32(com.ExecuteScalar().ToString());
        con.Close();
        if (temp == 1)
        {
            ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "alert message", "alert('Registered Successfully')", true);
        }

        else
        {
            Label1.ForeColor = System.Drawing.Color.Red;
            Label1.Text = "Invalid credentials";
        }
        Response.Redirect("HomePage.aspx");

    }




}
