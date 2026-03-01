using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

public partial class client_BBA : System.Web.UI.Page
{
    // Connection string to the database
    private string connectionString = @"Data Source=.\SQLEXPRESS;AttachDbFilename=E:\College\App_Data\Database.mdf;Integrated Security=True;User Instance=True";

    // Page load event: fetch data only when the page is first loaded
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindGrid();
        }
    }

    // Method to bind data to the GridView
    private void BindGrid()
    {
        try
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                // SQL query to fetch course data
                string query = "SELECT CourseID, CourseName, Semester, SubjectName FROM BBA";
                SqlDataAdapter da = new SqlDataAdapter(query, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);

                // Bind the DataTable to the GridView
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
