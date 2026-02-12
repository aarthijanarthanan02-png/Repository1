using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;


public partial class Feedback : System.Web.UI.Page
{
    
        SqlCommand cmd = new SqlCommand();
        SqlConnection con = new SqlConnection();


    protected void Page_Load(object sender, EventArgs e)
    {
            con.ConnectionString = @"Data Source=AAR-PC\SQLEXPRESS;Initial Catalog=Report;Integrated Security=True";
            con.Open();

        }

    
    
    protected void Button1_Click1(object sender, EventArgs e)
   {
       SqlCommand cmd = new SqlCommand("insert into fed " + "(Username,Email,Rating,Comments)values(@Username,@Email,@Rating,@Comments)", con);
            cmd.Parameters.AddWithValue("@Username", TextBox1.Text);
           
            cmd.Parameters.AddWithValue("@Email", TextBox2.Text);

            cmd.Parameters.AddWithValue("@Rating", DropDownList1.SelectedValue);
            cmd.Parameters.AddWithValue("@Comments", TextBox3.Text);

            cmd.ExecuteNonQuery();
            Label5.Text = " Feedback Submited";
            {
                ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "alert message", "alert('Submitted Successfully')", true);
            }
        }
    protected void Button2_Click(object sender, EventArgs e)
    {
        Response.Redirect("Gfeed.aspx");
    }
    protected void Button3_Click(object sender, EventArgs e)
    {
        Response.Redirect("HomePage.aspx");
    }
}


