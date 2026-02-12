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
public partial class Contact : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void Button1_Click(object sender, EventArgs e)
    {


        try
        {
            string firstName = TextBox1.Text.Trim();
            string lastName = TextBox2.Text.Trim();
            string email = TextBox3.Text.Trim();
            string location = TextBox4.Text.Trim();
            string contactNo = TextBox5.Text.Trim();
            string message = TextBox6.Text.Trim();

// Construct the email message
    string subject = "New Contact Form Submission";
    //string body = "Name: {firstName} {lastName}<br>Email: {email}<br>Location: {location}<br>Contact No: {contactNo}<br>Message: {message}";
    string body = "Name: " + firstName + " " + lastName + "<br>Email: " + email + "<br>Location: " + location + "<br>Contact No: " + contactNo + "<br>Message: " + message;


    // Email configuration  
    string smtpServer = "smtp.gmail.com"; // Update with your SMTP server
    int smtpPort = 587; // Update with your SMTP port
    string smtpUsername = "aarthi1242002@gmail.com"; // Update with your email address
    string smtpPassword = "gctx bnjl uifl xwke"; // Update with your email password

             
            // Create and configure the SMTP client
            SmtpClient smtpClient = new SmtpClient(smtpServer, smtpPort);
            smtpClient.Credentials = new NetworkCredential(smtpUsername, smtpPassword);
            smtpClient.EnableSsl = true;

            // Create and send the email message
            MailMessage mailMessage = new MailMessage();
            mailMessage.From = new MailAddress(email);
            mailMessage.To.Add("aarthi1242002@gmail.com"); // Update with the recipient's email address
            mailMessage.Subject = subject;
            mailMessage.Body = body;
            mailMessage.IsBodyHtml = true;

            smtpClient.Send(mailMessage);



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
            // You may want to log the exception details to a log file or database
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
}
 