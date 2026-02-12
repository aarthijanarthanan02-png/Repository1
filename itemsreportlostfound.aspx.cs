using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.IO;

public partial class itemsreportlostfound : System.Web.UI.Page
{

    protected void Button2_Click(object sender, EventArgs e)
    {
        String constring = @"Data Source=AAR-PC\SQLEXPRESS;Initial Catalog=Report;Integrated Security=True";
        SqlConnection con = new SqlConnection(constring);
        FileUpload1.SaveAs(Server.MapPath("~/piccs/") + Path.GetFileName(FileUpload1.FileName));
        String link = "piccs/" + Path.GetFileName(FileUpload1.FileName);


        String query = "insert into it2(Name, Email, MobileNo, Address, State, AdType, Category, ItemName, LocationPlace, DateLostFound, ItemDescription, ImagePath)values('" + TextBox1.Text + "','" + TextBox3.Text + "','" + TextBox4.Text + "','" + TextBox5.Text + "','" + DropDownList1.SelectedValue + "','" + DropDownList3.SelectedValue + "','" + DropDownList4.SelectedValue + "','" + TextBox8.Text + "','" + TextBox10.Text + "','" + TextBox7.Text + "','" + TextBox9.Text + "','" + link + "')";
        //(@Name, @Email, @MobileNo, @Address, @State, @AdType, @Category, @ItemName, @LocationPlace, @DateLostFound, @ItemDescription, @ImagePath)", connection))


        SqlCommand cmd = new SqlCommand(query, con);
        con.Open();
        cmd.ExecuteNonQuery();
        con.Close();
        Label4.Text = "Data has been saved successfully";
        TextBox1.Text = "";
        TextBox4.Text = "";
        TextBox3.Text = "";


        Response.Write("<script>alert('Data has been submitted')</script>");

    }
}