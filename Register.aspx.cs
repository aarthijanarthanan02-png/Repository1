using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Net.Mail;
using System.Net;
public partial class Register : System.Web.UI.Page
{
    SqlCommand cmd = new SqlCommand();
    SqlConnection con = new SqlConnection();

    protected void Page_Load(object sender, EventArgs e)
    {
        con.ConnectionString = @"Data Source=AAR-PC\SQLEXPRESS;Initial Catalog=Report;Integrated Security=True";
        con.Open();
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        SqlCommand cmd = new SqlCommand("insert into reg " + "(id,fname,lname,email,gender,address,phone,password)values(@id,@fname,@lname,@email,@gender,@address,@phone,@password)", con);
        cmd.Parameters.AddWithValue("@id", TextBox9.Text);
        cmd.Parameters.AddWithValue("@fname", TextBox1.Text);
        cmd.Parameters.AddWithValue("@lname", TextBox2.Text);
        cmd.Parameters.AddWithValue("@email", TextBox3.Text);
        cmd.Parameters.AddWithValue("@gender", DropDownList1.SelectedItem.Value);
        cmd.Parameters.AddWithValue("@address", TextBox6.Text);
        cmd.Parameters.AddWithValue("@phone", TextBox7.Text);
        cmd.Parameters.AddWithValue("@password", TextBox8.Text);
        cmd.ExecuteNonQuery();

        SmtpClient smtp = new SmtpClient();
        smtp.Host = "smtp.gmail.com";
        smtp.Port = 587;
        smtp.Credentials = new System.Net.NetworkCredential("aarthi1242002@gmail.com", "gctx bnjl uifl xwke");
        smtp.EnableSsl = true;

        MailMessage msg = new MailMessage();
        msg.Subject = "Hello " + TextBox1.Text + " Thanks for Registering";
        msg.Body = "Hi " + TextBox1.Text + TextBox2.Text+ ",\n\n" +
                   "Thank you for registering on our website. We are excited to have you as a member of our community.\n" +
                   "If you have any questions or need assistance, feel free to contact us.\n\n" +
                   "Best regards,\n";
                    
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

       
       
        {
            ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "alert message", "alert('Registered Successfully')", true);
        }
        Response.Redirect("TrsptLog.aspx");
    }
    protected void Button2_Click(object sender, EventArgs e)
    {
        Response.Redirect("TrsptLog.aspx");
    }
}