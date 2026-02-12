using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Net;
using System.Net.Mail;
using System.Web.UI;
using System.IO;
using System.Net.Mail;
using System.Net;
using System.Web;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI.WebControls;

  
public partial class lostfound : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // You can perform any initialization here if needed
        }

        


    }

    protected void Button2_Click(object sender, EventArgs e)
    {
        // Get values from the form
        string Name = TextBox1.Text;
        string Email = TextBox3.Text;
        string MobileNo = TextBox4.Text;
        string Address = TextBox5.Text;
        string State = DropDownList1.SelectedValue;
        string AdType = DropDownList3.SelectedValue;
        string Category = DropDownList4.SelectedValue;
        string ItemName = TextBox8.Text;
        string LocationPlace = TextBox10.Text;
        string DateLostFound = TextBox7.Text;
        string ItemDescription = TextBox9.Text;


        // Upload image if FileUpload has a file
        byte[] imageBytes = null;
        if (FileUpload1.HasFile)
        {
            imageBytes = ReadFile(FileUpload1.PostedFile);
        }
         
        //string imagePath = "path/to/your/image.jpg";

        string imagePath = @"C:\piccs\Image.jpg";

        SaveReportedItemToDatabase(Name, Email, MobileNo, Address, State, AdType, Category, ItemName, LocationPlace, DateLostFound, ItemDescription, imagePath);

        // You can redirect the user to another page or show a success message as needed
        Response.Write("<script>alert('Report submitted successfully!');</script>");
    }

    private byte[] ReadFile(HttpPostedFile file)
    {
        try
        {
            if (file != null && file.ContentLength > 0)
            {
                using (Stream fs = file.InputStream)
                {
                    using (MemoryStream ms = new MemoryStream())
                    {
                        fs.CopyTo(ms);
                        return ms.ToArray();
                    }
                }
            }
            else
            {
                // Handle the case when no file is selected
                // You may display an error message or take appropriate action
                return null;
            }
        }
        catch (Exception ex)
        {
            // Log or handle the exception as needed
            throw new Exception("Error reading file: " + ex.Message);
        }
    }


    private void SaveReportedItemToDatabase(string Name, string Email, string MobileNo, string Address, string State, string AdType, string Category, string ItemName, string LocationPlace, string DateLostFound, string ItemDescription, string imagePath)
    {
        // Replace the connection string with your actual database details
        string connectionString = @"Data Source=AAR-PC\SQLEXPRESS;Initial Catalog=Report;Integrated Security=True";

        using (SqlConnection connection = new SqlConnection(connectionString))
        {
            using (SqlCommand command = new SqlCommand("INSERT INTO it (Name, Email, MobileNo, Address, State, AdType, Category, ItemName, LocationPlace, DateLostFound, ItemDescription, ImagePath) VALUES (@Name, @Email, @MobileNo, @Address, @State, @AdType, @Category, @ItemName, @LocationPlace, @DateLostFound, @ItemDescription, @ImagePath)", connection))
            {
                try
                {
                    command.Parameters.AddWithValue("@Name", Name);
                    command.Parameters.AddWithValue("@Email", Email);
                    command.Parameters.AddWithValue("@MobileNo", MobileNo);
                    command.Parameters.AddWithValue("@Address", Address);
                    command.Parameters.AddWithValue("@State", State);
                    command.Parameters.AddWithValue("@AdType", AdType);
                    command.Parameters.AddWithValue("@Category", Category);
                    command.Parameters.AddWithValue("@ItemName", ItemName);
                    command.Parameters.AddWithValue("@LocationPlace", LocationPlace);
                    command.Parameters.AddWithValue("@DateLostFound", DateLostFound);
                    command.Parameters.AddWithValue("@ItemDescription", ItemDescription);
                    command.Parameters.AddWithValue("@ImagePath", imagePath);

                    connection.Open();
                    command.ExecuteNonQuery();
                }
                catch (SqlException ex)
                {
                    // Handle the SQL exception
                    // You can log the exception details, display an error message, or take appropriate action
                    // For now, rethrow the exception
                    throw new Exception("Error executing SQL command: " + ex.Message, ex);
                }
            }
        }
    }

    

     
}
