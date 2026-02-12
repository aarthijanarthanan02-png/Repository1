using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

public partial class gridRegister : System.Web.UI.Page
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
                // Get the value from the 'fname' column instead of converting the rollno
                string id = row.Cells[1].Text;

                // Call the deleterow function with the correct parameter
                deleterow(id);
            }
        }

        // After the loop, rebind the GridView to reflect the changes
        GridView1.DataBind();
        Label1.Text = "Selected Row Data Has Been Deleted";
    }

    // Modify the deleterow function to accept a string parameter (fname)
    private void deleterow(string id)
    {
        // Use parameterized query to prevent SQL injection
        string mycon = @"Data Source=AAR-PC\SQLEXPRESS;Initial Catalog=Report;Integrated Security=True";
        string deleteData = "DELETE FROM reg WHERE id = @idToDelete";

        try
        {
            using (SqlConnection con = new SqlConnection(mycon))
            {
                using (SqlCommand cmd = new SqlCommand(deleteData, con))
                {
                    // Add parameter to the SqlCommand
                    cmd.Parameters.AddWithValue("@idToDelete", id);

                    con.Open();
                    cmd.ExecuteNonQuery();
                }
            }
        }
        catch (Exception ex)
        {
            // Log or display the exception details
            // This is just for debugging purposes; don't use it in production.
            Response.Write("Error: " + ex.Message);
        }
    }
    protected void Button2_Click(object sender, EventArgs e)
    {
        Response.Redirect("Home.aspx");
    }
}
