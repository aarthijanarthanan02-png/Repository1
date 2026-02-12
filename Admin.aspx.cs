using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Net.Mail;
using System.Net;
using System.Data.SqlClient;

public partial class Admin : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        Label1.Visible = false;
    }
    protected void Button1_Click(object sender, EventArgs e)
    { 
        string connectionString = @"Data Source=.\SQLEXPRESS;AttachDbFilename=|DataDirectory|\LostAndFound.mdf;Integrated Security=True;User Instance=True";

        using (SqlConnection sqlCon = new SqlConnection(connectionString))
        {
            sqlCon.Open();

            string query = "SELECT COUNT(1) FROM log WHERE username=@username AND password=@password";
            SqlCommand sqlCmd = new SqlCommand(query, sqlCon); // Pass sqlCon here

            sqlCmd.Parameters.AddWithValue("@username", TextBox1.Text.Trim());
            sqlCmd.Parameters.AddWithValue("@password", TextBox2.Text.Trim());

            int count = Convert.ToInt32(sqlCmd.ExecuteScalar());

            if (count == 1)
            {
                Session["username"] = TextBox1.Text.Trim();
                {
                    ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "alert message", "alert('Registered Successfully')", true);
                }
            }

            else
            {
                Label1.Visible = true;
                Label1.Text = "Invalid User";
            }
            
        }
        Response.Redirect("Home.aspx"); 



        SmtpClient smtp = new SmtpClient();
        smtp.Host = "smtp.gmail.com";
        smtp.Port = 587;
        smtp.Credentials = new System.Net.NetworkCredential("aarthi1242002@gmail.com", "gctx bnjl uifl xwke");
        smtp.EnableSsl = true;

        MailMessage msg = new MailMessage();
        msg.Subject = "Hello " + TextBox1.Text + " Admin login successful. Welcome!";
        msg.Body = "Hi " + TextBox1.Text + ",\n\n" +
                   "Thank you for Loging";

        string toaddress = TextBox3.Text; // Use email address from TextBox3
        msg.To.Add(toaddress);
        string fromaddress = "aarthi1242002@gmail.com"; // Remove angle brackets
        msg.From = new MailAddress(fromaddress);

        try
        {
            smtp.Send(msg);
            Label1.Text = "You have registered successfully";
        }
        catch (Exception ex)
        {
            // Handle the exception appropriately (log, display error message, etc.)
            Label1.Text = "Error: " + ex.Message;
        }









    }
    protected void Button2_Click(object sender, EventArgs e)
    {
        //Response.Redirect("Home.aspx"); 
    }
}