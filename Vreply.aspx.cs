using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
public partial class Vreply : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
       // Label1.Text = Request.QueryString["complaintid"].ToString();

        if (Request.QueryString["complaintid"] != null)
        {
            int complaintid = Convert.ToInt16(Request.QueryString["complaintid"].ToString());
            String mycon = @"Data Source=AAR-PC\SQLEXPRESS;Initial Catalog=Report;Integrated Security=True";
            String myquery = "select * from complaintdetail where complaintid="+complaintid;
            SqlConnection con = new SqlConnection(mycon);
            SqlCommand cmd = new SqlCommand();
            cmd.CommandText = myquery;
            cmd.Connection = con;
            SqlDataAdapter da = new SqlDataAdapter();
            da.SelectCommand = cmd;
            DataSet ds = new DataSet();
            da.Fill(ds);
            if(ds.Tables[0].Rows.Count>0)
            {
                Label2.Text=ds.Tables[0].Rows[0]["complaintid"].ToString();
            Label3.Text=ds.Tables[0].Rows[0]["registerdatetime"].ToString();
            Label4.Text=ds.Tables[0].Rows[0]["cname"].ToString();
            Label5.Text=ds.Tables[0].Rows[0]["complaintdetail"].ToString();
            Label6.Text=ds.Tables[0].Rows[0]["status"].ToString();
             
            }
        else
        {
            Response.Redirect("ViewAllComplaintinadmin.aspx");
        }
        con.Close();
        }
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        String mycon = @"Data Source=AAR-PC\SQLEXPRESS;Initial Catalog=Report;Integrated Security=True";
        String updatedata = "update ComplaintDetail set status= 'processed'" + ",replymsg='" + TextBox1.Text + " 'where complaintid="+Label2.Text;
        SqlConnection con = new SqlConnection(mycon);
        con.Open();
        SqlCommand cmd = new SqlCommand();
        cmd.CommandText = updatedata;
        cmd.Connection = con;
        cmd.ExecuteNonQuery();
        Label7.Text = "Reply has been Processed Properly";
    }
    protected void Button2_Click(object sender, EventArgs e)
    {
        Response.Redirect("Home.aspx");
    }
}