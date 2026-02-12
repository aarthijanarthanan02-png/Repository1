using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;


public partial class adminLOFO : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(@"Data Source=AAR-PC\SQLEXPRESS;Initial Catalog=Report;Integrated Security=True");

    protected void Page_Load(object sender, EventArgs e)
    {
        if (con.State == ConnectionState.Open)
        {
            con.Close();
        }
        con.Open();

        if (!IsPostBack) // Only call disp_data on initial page load, not on postbacks
        {
            disp_data();
        }
    }

    
    protected void Button1_Click(object sender, EventArgs e)
    {

        SqlCommand cmd = con.CreateCommand();
        cmd.CommandType = CommandType.Text;
        cmd.CommandText = "insert into it2 values('" +TextBox1.Text + "','" +TextBox3.Text+ "','" +TextBox4.Text+ "','" + TextBox5.Text + "','" + DropDownList1.SelectedValue + "','" + DropDownList3.SelectedValue+ "','" +DropDownList4.SelectedValue+ "','" +TextBox8.Text+ "','" + TextBox10.Text + "','" + TextBox7.Text + "','" + TextBox9.Text + "','" +FileUpload1.HasFile+ "')";
        cmd.ExecuteNonQuery();


       TextBox1.Text = "";
       TextBox3.Text = "";
       TextBox4.Text = "";
       TextBox5.Text = "";
       DropDownList1.SelectedValue = "";
       DropDownList3.SelectedValue = "";
       DropDownList4.SelectedValue = "";
       TextBox8.Text = "";
       TextBox10.Text = "";
       TextBox7.Text = "";
       TextBox9.Text = "";
      


        disp_data();

    }

    public void disp_data()
    {
        SqlCommand cmd = con.CreateCommand();
        cmd.CommandType = CommandType.Text;
        cmd.CommandText = "SELECT * FROM it2";

        DataTable dt = new DataTable();
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        da.Fill(dt);
        GridView1.DataSource = dt;
        GridView1.DataBind();
    }


    protected void Button2_Click(object sender, EventArgs e)
    {
        SqlCommand cmd = con.CreateCommand();
        cmd.CommandType = CommandType.Text;
        cmd.CommandText = "DELETE FROM it2 WHERE name = @NameToDelete";

        cmd.Parameters.AddWithValue("@NameToDelete", TextBox1.Text);

        cmd.ExecuteNonQuery();

        TextBox1.Text = "";
        disp_data();


        Response.Write("<script>alert('one record deleted')</script>");
    }
    protected void Button3_Click(object sender, EventArgs e)
    {

        SqlCommand cmd = con.CreateCommand();
        cmd.CommandType = CommandType.Text;
        cmd.CommandText = "UPDATE it2 SET Name=@NewName, Email=@NewEmail, MobileNo=@NewMobileNo, Address=@NewAddress, State=@NewState, AdType=@NewAdType, Category=@NewCategory, ItemName=@NewItemName, LocationPlace=@NewLocationPlace, DateLostFound=@NewDateLostFound, ItemDescription=@NewItemDescription, ImagePath=@NewImagePath WHERE Name = @OldName";

        cmd.Parameters.AddWithValue("@NewName", TextBox1.Text);
        cmd.Parameters.AddWithValue("@NewEmail", TextBox3.Text);
        cmd.Parameters.AddWithValue("@NewMobileNo", TextBox4.Text);
        cmd.Parameters.AddWithValue("@NewAddress", TextBox5.Text);
        cmd.Parameters.AddWithValue("@NewState", DropDownList1.SelectedValue);
        cmd.Parameters.AddWithValue("@NewAdType", DropDownList3.SelectedValue);
        cmd.Parameters.AddWithValue("@NewCategory", DropDownList4.SelectedValue);
        cmd.Parameters.AddWithValue("@NewItemName", TextBox8.Text);
        cmd.Parameters.AddWithValue("@NewLocationPlace", TextBox10.Text);
        cmd.Parameters.AddWithValue("@NewDateLostFound", TextBox7.Text);
        cmd.Parameters.AddWithValue("@NewItemDescription", TextBox9.Text);
        if (FileUpload1.HasFile)
        {
            // If there is a file, you may want to save it and store the path in the database
            string imagePath = "path/to/your/uploads/" + FileUpload1.FileName;
           
            cmd.Parameters.AddWithValue("@NewImagePath", imagePath);
        }
        else
        {
            // If no file is uploaded, you may want to keep the existing path or set it to NULL
            cmd.Parameters.AddWithValue("@NewImagePath", DBNull.Value);
        }

        cmd.Parameters.AddWithValue("@OldName", TextBox11.Text);

        cmd.ExecuteNonQuery();

        disp_data();

    }
    protected void Button4_Click(object sender, EventArgs e)
    {
        disp_data();
    }
    protected void Button5_Click(object sender, EventArgs e)
    {
        Response.Redirect("Home.aspx");
    }
}