using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.IO;
public partial class picbrows : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        String constring = @"Data Source=AAR-PC\SQLEXPRESS;Initial Catalog=Report;Integrated Security=True";
        SqlConnection con = new SqlConnection(constring);
        FileUpload1.SaveAs(Server.MapPath("~/piccs/") + Path.GetFileName(FileUpload1.FileName));
        String link = "piccs/" + Path.GetFileName(FileUpload1.FileName);
       
        
        String query = "insert into it(Name, Email, MobileNo, Address, State, AdType, Category, ItemName, LocationPlace, DateLostFound, ItemDescription, ImagePath) values('" + TextBox1.Text + "','" + TextBox2.Text + "','" + TextBox3.Text + "','" + link + "')";
        //(@Name, @Email, @MobileNo, @Address, @State, @AdType, @Category, @ItemName, @LocationPlace, @DateLostFound, @ItemDescription, @ImagePath)", connection))
            
        
        SqlCommand cmd = new SqlCommand(query, con);
        con.Open();
        cmd.ExecuteNonQuery();
        con.Close();
        Label2.Text = "data has ben saved successfully";
        TextBox1.Text = "";
        TextBox2.Text = "";
        TextBox3.Text = "";

       
    }
}