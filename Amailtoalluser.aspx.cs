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

public partial class Amailtoalluser : System.Web.UI.Page
{
    static int totalemailsent;

    protected void Page_Load(object sender, EventArgs e)
    {
        countRegistration();
        totalemailsent = 0;
    }

    protected void Button1_Click(object sender, EventArgs e)
    {
        String mycon = @"Data Source=AAR-PC\SQLEXPRESS;Initial Catalog=Report;Integrated Security=True";
        String myquery = "Select * from reg";
        SqlConnection con = new SqlConnection(mycon);
        SqlCommand cmd = new SqlCommand();
        cmd.CommandText = myquery;
        cmd.Connection = con;
        SqlDataAdapter da = new SqlDataAdapter();
        da.SelectCommand = cmd;
        DataSet ds = new DataSet();
        da.Fill(ds);
        int rowcounter = ds.Tables[0].Rows.Count;
        int i = 0;


        if (ds.Tables[0].Columns.Contains("email") && ds.Tables[0].Columns.Contains("fname"))
        {
            while (i < rowcounter)
            {
                sendemail(
                    ds.Tables[0].Rows[i]["email"].ToString(),
                    ds.Tables[0].Rows[i]["fname"].ToString(),
                    "Subject Text",
                    "Message Text"
                );
                i++;
            }
        }
        else
        {
            // Handle the case where columns are missing
        }





        Label2.Text = "Total Emails " + totalemailsent + " Sent to Registered Users Successfully";
    }

    private void sendemail(string email, string fname, string Subject, string message)
    {
        SmtpClient smtp = new SmtpClient();
        smtp.Host = "smtp.gmail.com";
        smtp.Port = 587;
        smtp.Credentials = new System.Net.NetworkCredential("aarthi1242002@gmail.com", "gctx bnjl uifl xwke");
        smtp.EnableSsl = true;

        MailMessage msg = new MailMessage();
        msg.Subject = TextBox1.Text;
        msg.Body = "Dear " + fname + ",\n\n" + TextBox2.Text + ",\n\n Thank & Regards ";


        string toaddress = email;
        msg.To.Add(toaddress);
        string fromaddress = "Lost And Found <aarthi1242002@gmail.com>";
        msg.From = new MailAddress(fromaddress);

        try
        {
            smtp.Send(msg);
            totalemailsent = totalemailsent + 1;
        }
        catch (Exception ex)
        {
            // Log the exception or display an error message
            // LogException(ex); // Create a method to log exceptions

            // Optionally, you can display a user-friendly error message
            Label1.Text = "Error sending email: " + ex.Message;
        }
        finally
        {
            // Dispose of resources to ensure proper cleanup
            msg.Dispose();
            smtp.Dispose();
        }
    }




    private void countRegistration()
    {
        String mycon = @"Data Source=AAR-PC\SQLEXPRESS;Initial Catalog=Report;Integrated Security=True";
        String myquery = "Select count(*)from reg";
        SqlConnection con = new SqlConnection(mycon);
        SqlCommand cmd = new SqlCommand();
        cmd.CommandText = myquery;
        cmd.Connection = con;
        SqlDataAdapter da = new SqlDataAdapter();
        da.SelectCommand = cmd;
        DataSet ds = new DataSet();
        da.Fill(ds);
        Label1.Text = ds.Tables[0].Rows[0][0].ToString();
        con.Close();
    }
    protected void Button2_Click(object sender, EventArgs e)
    {
        Response.Redirect("Home.aspx");
    }
}
