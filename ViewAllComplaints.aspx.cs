using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
public partial class ViewAllComplaints : System.Web.UI.Page
{
    static int complaintid;
    protected void Page_Load(object sender, EventArgs e)
    {
        getcomplaintid();
        Label2.Text = DateTime.Now.ToLongDateString().ToString() + "" + DateTime.Now.ToLongTimeString().ToString();
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        String query = "insert into ComplaintDetail(complaintid,registerdatetime,cname,complaintdetail,status)values( '" + complaintid + " ', '" + Label2.Text + " ', ' " + TextBox1.Text + "', ' " + TextBox2.Text + " ', 'Under Processing')";
        String mycon = @"Data Source=AAR-PC\SQLEXPRESS;Initial Catalog=Report;Integrated Security=True";
        SqlConnection con = new SqlConnection(mycon);
        con.Open();
        SqlCommand cmd = new SqlCommand();
        cmd.CommandText = query;
        cmd.Connection = con;
        cmd.ExecuteNonQuery();
        TextBox1.Text = "";
        TextBox2.Text = "";
        Label3.Text = "Your Complaint id is" + complaintid + ".You can check the Status of Complaint using ComplainID";


    }

    public void getcomplaintid()
    {
        String mycon = @"Data Source=AAR-PC\SQLEXPRESS;Initial Catalog=Report;Integrated Security=True";
        SqlConnection con = new SqlConnection(mycon);
        String myquery = "SELECT Complaintid FROM Complaintdetail";
        SqlCommand cmd = new SqlCommand();
        cmd.CommandText = myquery;
        cmd.Connection = con;
        SqlDataAdapter da = new SqlDataAdapter();
        da.SelectCommand = cmd;
        DataSet ds = new DataSet();
        da.Fill(ds);
        con.Close();

        if (ds.Tables[0].Rows.Count < 1)
        {
            complaintid = 1; // Set initial value as 1
        }
        else
        {
            String mycon1 = @"Data Source=AAR-PC\SQLEXPRESS;Initial Catalog=Report;Integrated Security=True";
            SqlConnection scon1 = new SqlConnection(mycon1);
            String myquery1 = "SELECT MAX(complaintid) FROM ComplaintDetail";
            SqlCommand cmd1 = new SqlCommand();
            cmd1.CommandText = myquery1;
            cmd1.Connection = scon1;
            SqlDataAdapter da1 = new SqlDataAdapter();
            da1.SelectCommand = cmd1;
            DataSet ds1 = new DataSet();
            da1.Fill(ds1);
            scon1.Close();

            if (ds1.Tables[0].Rows.Count > 0 && !string.IsNullOrEmpty(ds1.Tables[0].Rows[0][0].ToString()))
            {
                int latestComplaintId = Convert.ToInt32(ds1.Tables[0].Rows[0][0]);
                complaintid = latestComplaintId + 1;
            }
            else
            {
                complaintid = 1; // Set initial value as 1
            }
        }
    }

}