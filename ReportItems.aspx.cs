using System;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI;
using System.Web;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI.WebControls;
 

public partial class ReportItems : System.Web.UI.Page
{
    private string connectionString = "Data Source=AAR-PC\\SQLEXPRESS;Initial Catalog=Report;Integrated Security=True";

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        try
        {
            if (FileUpload1.HasFile)
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    con.Open();
                    SqlCommand cmd = new SqlCommand("INSERT INTO ReportItems (ID, ItemType, ItemName, Details, TimeFound, DateFound, ImagePath) VALUES (@ID, @ItemType, @ItemName, @Details, @TimeFound, @DateFound, @ImagePath)", con);
                    cmd.Parameters.AddWithValue("@ID", TextBox1.Text);
                    cmd.Parameters.AddWithValue("@ItemType", DropDownList1.SelectedValue);
                    cmd.Parameters.AddWithValue("@ItemName", TextBox2.Text);
                    cmd.Parameters.AddWithValue("@Details", TextBox3.Text);
                    cmd.Parameters.AddWithValue("@TimeFound", TextBox4.Text);
                    cmd.Parameters.AddWithValue("@DateFound", TextBox5.Text);
                    cmd.Parameters.AddWithValue("@ImagePath", FileUpload1.FileBytes);

                    cmd.ExecuteNonQuery();
                    Label1.Text = "Report submitted successfully";
                }
            }
            else
            {
                Label1.Text = "Please select an image file.";
            }
        }
        catch (Exception ex)
        {
            Label1.Text = "An error occurred: " + ex.Message;
        }
    }
}