using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
public partial class Afeed : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void Button1_Click(object sender, EventArgs e)
    {
        foreach (GridViewRow row in GridView1.Rows)
        {
            CheckBox cbox = (CheckBox)row.Cells[0].FindControl("CheckBox1");

            if (cbox.Checked)
            {
                // Get the value from the Username column instead of converting the rollno
                string username = row.Cells[1].Text;

                // Call the deleterow function with the correct parameter
                deleterow(username);
            }
        }

        // After the loop, rebind the GridView to reflect the changes
        GridView1.DataBind();
        Label1.Text = "Selected Row Data Has Been Deleted";
    }

    // Modify the deleterow function to accept a string parameter (Username)
    private void deleterow(string Username)
    {
        // Use parameterized query to prevent SQL injection
        string mycon = "Data Source=AAR-PC\\SQLEXPRESS;Initial Catalog=Report;Integrated Security=True";
        string deleteData = "DELETE FROM fed WHERE Username = @UsernameToDelete";

        using (SqlConnection con = new SqlConnection(mycon))
        {
            using (SqlCommand cmd = new SqlCommand(deleteData, con))
            {
                // Add parameter to the SqlCommand
                cmd.Parameters.AddWithValue("@UsernameToDelete", Username);

                con.Open();
                cmd.ExecuteNonQuery();
            }
        }
    }
    protected void Button2_Click(object sender, EventArgs e)
    {
        Response.Redirect("Home.aspx");
    }
}