using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Net.Mail;
using System.Net;
public partial class Forget : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        string password;
        string mycon = @"Data Source=.\SQLEXPRESS;AttachDbFilename=|DataDirectory|\LostAndFound.mdf;Integrated Security=True;User Instance=True";
        string myquery = "select * from [reg] where fname='" + TextBox2.Text + "' and email='" + TextBox1.Text + "'";
        SqlConnection con = new SqlConnection(mycon);
        SqlCommand cmd = new SqlCommand();
        cmd.CommandText = myquery;
        cmd.Connection = con;
        SqlDataAdapter da = new SqlDataAdapter();
        da.SelectCommand = cmd;
        DataSet ds = new DataSet();
        da.Fill(ds);
        if (ds.Tables[0].Rows.Count > 0)
        {
            password = ds.Tables[0].Rows[0]["password"].ToString();
            sendpassword(password, TextBox2.Text);
            Label1.Text = "Your password reset instructions have been sent to your registered email id";
        }
        else
        {
            Label1.Text = "Your username is not valid or the email is not registered";
        }

        con.Close();
    }
    private void sendpassword(String password, String email)
    {
        SmtpClient smtp = new SmtpClient();
        smtp.Host = "smtp.gmail.com";
        smtp.Port = 587;
        smtp.Credentials = new System.Net.NetworkCredential("aarthi1242002@gmail.com", "gctx bnjl uifl xwke"); // Use App Password
        smtp.EnableSsl = true;

        MailMessage msg = new MailMessage();
        // ... (rest of your code)

        msg.Subject = "Forgot password";
        msg.Body = "Dear " + TextBox2.Text + ",\n\n";
        msg.Body += "A password reset request has been initiated for your account.\n";
        msg.Body += "If you did not request this, please ignore this email.\n";
        msg.Body += "Your current password is not disclosed for security reasons.\n";
       // msg.Body += "Click the link below to reset your password.\n http://localhost:49697/LOSTANDFOUND/ResetPass.aspx";
        msg.Body += "\n\nThanks & Regards";

        string toaddress = TextBox1.Text;
        msg.To.Add(toaddress);

        string fromaddress = "aarthi <aarthi1242002@gmail.com>";
        msg.From = new MailAddress(fromaddress);

        try
        {
            smtp.Send(msg);
        }
        catch
        {
            throw;
        }
         
    }
    
}
