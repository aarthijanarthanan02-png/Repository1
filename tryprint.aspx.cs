using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

public partial class tryprint : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // Check if 'id' query string parameter is present
            if (Request.QueryString["id"] != null)
            {
                string imagePath = Request.QueryString["id"];
                // Use the imagePath as needed
            }

            // Check if 'apid' query string parameter is present
            if (Request.QueryString["apid"] != null)
            {
                int apid;
                if (int.TryParse(Request.QueryString["apid"], out apid))
                {
                    // Call a method to fetch data from the database based on 'apid'
                    DisplayData(apid);
                }
            }
        }
    }

    private void DisplayData(int apid)
    {
        try
        {
            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["pro"].ConnectionString))
            {
                con.Open();
                string query = "SELECT * FROM lostfound WHERE id = @apid";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@apid", apid);

                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);

                        if (dt.Rows.Count > 0)
                        {
                            string printstr = "<div style='background:#F9F76499; font-family:Arial,Helvetica,Verdana,sans-serif; font-size:18px; margin:0; padding:0;'>";
                            // ... (HTML formatting continues)

                            // Set the generated HTML to the Label
                            Label1.Text = printstr;
                        }
                    }
                }
            }
        }
        catch (Exception ex)
        {
            // Handle exceptions, log errors, etc.
            // You might want to redirect to an error page or show a user-friendly error message.
            Response.Write("Error: " + ex.Message);
        }
    }

    protected void Button1_Click(object sender, EventArgs e)
    {
        Response.Redirect("Home.aspx");
    }
}
