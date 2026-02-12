using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Net;
using System.Net.Mail;
 

public partial class aNotifi : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // Bind sent emails only on the initial page load, not on postbacks
            BindSentEmails();
        }
    }

    protected void Button1_Click(object sender, EventArgs e)
    {
        try
        {
            // Retrieve form input values
            string firstName = TextBox1.Text.Trim();
            string lastName = TextBox2.Text.Trim();
            string email = TextBox3.Text.Trim();
            string location = TextBox4.Text.Trim();
            string contactNo = TextBox5.Text.Trim();
            string message = TextBox6.Text.Trim();

            // Construct the email message
            string subject = "New Contact Form Submission";
            string body = "Name: " + firstName + " " + lastName + "<br>Email: " + email + "<br>Location: " + location + "<br>Contact No: " + contactNo + "<br>Message: " + message;

            // Email configuration
            string smtpServer = "smtp.gmail.com";
            int smtpPort = 587;
            string smtpUsername = "aarthi1242002@gmail.com";
            string smtpPassword = "gctx bnjl uifl xwke"; // Update with your email password

            // Create and configure the SMTP client
            SmtpClient smtpClient = new SmtpClient(smtpServer, smtpPort);
            smtpClient.Credentials = new NetworkCredential(smtpUsername, smtpPassword);
            smtpClient.EnableSsl = true;

            // Update recipient email addresses
            string[] recipients = { "janarthananaarthi@gmail.com", "aarthi1242002@gmail.com", "recipient3@example.com" };

            // Create and send the email message to multiple recipients
            MailMessage mailMessage = new MailMessage();
            mailMessage.From = new MailAddress(email);

            foreach (string recipient in recipients)
            {
                mailMessage.To.Add(recipient);
            }

            mailMessage.Subject = subject;
            mailMessage.Body = body;
            mailMessage.IsBodyHtml = true;

            // Send the email
            smtpClient.Send(mailMessage);

            // Log the sent email to the database
            LogSentEmail(email, string.Join(",", recipients), subject, body);

            // Display success message
            Label1.Text = "Your message has been sent successfully!";
            Label1.ForeColor = System.Drawing.Color.Green;

            // Clear TextBoxes after successful submission
            ClearTextBoxes();
        }
        catch (Exception ex)
        {
            // Display error message
            Label1.Text = "An error occurred while sending the message. Please try again later.";
            Label1.ForeColor = System.Drawing.Color.Red;
            // Log the exception for debugging purposes
            // Logger.Log(ex);
        }
    }

    private void ClearTextBoxes()
    {
        // Clear all TextBoxes on the form
        TextBox1.Text = "";
        TextBox2.Text = "";
        TextBox3.Text = "";
        TextBox4.Text = "";
        TextBox5.Text = "";
        TextBox6.Text = "";
    }

    private void LogSentEmail(string senderEmail, string recipientEmails, string subject, string body)
    {
        // Log the sent email to the database
        using (SqlConnection connection = new SqlConnection(@"Data Source=AAR-PC\SQLEXPRESS;Initial Catalog=Report;Integrated Security=True"))
        {
            connection.Open();

            string insertQuery = "INSERT INTO SentEmails (SenderEmail, RecipientEmails, Subject, Body, SentDateTime) VALUES (@SenderEmail, @RecipientEmails, @Subject, @Body, @SentDateTime)";

            using (SqlCommand cmd = new SqlCommand(insertQuery, connection))
            {
                cmd.Parameters.AddWithValue("@SenderEmail", senderEmail);
                cmd.Parameters.AddWithValue("@RecipientEmails", recipientEmails);
                cmd.Parameters.AddWithValue("@Subject", subject);
                cmd.Parameters.AddWithValue("@Body", body);
                cmd.Parameters.AddWithValue("@SentDateTime", DateTime.Now);

                cmd.ExecuteNonQuery();
            }
        }
    }

    private DataTable GetSentEmails()
    {
        DataTable dt = new DataTable();
        using (SqlConnection connection = new SqlConnection(@"Data Source=AAR-PC\SQLEXPRESS;Initial Catalog=Report;Integrated Security=True"))
        {
            connection.Open();

            string selectQuery = "SELECT * FROM SentEmails ORDER BY SentDateTime DESC";

            using (SqlCommand cmd = new SqlCommand(selectQuery, connection))
            {
                using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                {
                    adapter.Fill(dt);
                }
            }
        }
        return dt;
    }

    private void BindSentEmails()
    {
        DataTable dt = GetSentEmails();
        GridView1.DataSource = dt;
        GridView1.DataBind();
    }
}