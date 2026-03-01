using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

public partial class client_BCOM : System.Web.UI.Page
{
    // Replace with your actual connection string
    string connectionString = @"Data Source=.\SQLEXPRESS;AttachDbFilename=E:\College\App_Data\Database.mdf;Integrated Security=True;User Instance=True";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindGridView();
        }
    }

    // Bind GridView to display course data using a SELECT query
    private void BindGridView()
    {
        try
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                // Execute only the SELECT query
                SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM bcom", conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                GridViewCourses.DataSource = dt;
                GridViewCourses.DataBind();
            }
        }
        catch (Exception ex)
        {
            lblErrorMessage.Text = "Error while fetching data: " + ex.Message;
            lblErrorMessage.Visible = true;
        }
    }
}
