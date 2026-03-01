using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class client_faculty : System.Web.UI.Page
{
    // Connection string for database
    private string connectionString = @"Data Source=.\SQLEXPRESS;AttachDbFilename=E:\College\App_Data\Database.mdf;Integrated Security=True;User Instance=True";

    protected void Page_Load(object sender, EventArgs e)
    {
        // Check if the page is being loaded for the first time (not a postback)
        if (!IsPostBack)
        {
            // Load faculty data
            LoadFacultyData();
        }
    }

    // Method to load faculty data into the Repeater
    private void LoadFacultyData()
    {
        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            try
            {
                // SQL query to fetch faculty details
                string query = "SELECT Name, Department, Qualification, Experience, ProfileImage FROM BCA_Faculty";
                SqlDataAdapter da = new SqlDataAdapter(query, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);

                // Check if data is returned
                if (dt.Rows.Count > 0)
                {
                    // Bind the data to the Repeater
                    rptFaculty.DataSource = dt;
                    rptFaculty.DataBind();
                }
                else
                {
                    lblMessage.Text = "No faculty records found.";
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                    lblMessage.Visible = true;
                }
            }
            catch (Exception ex)
            {
                // Display an error message if there is an issue with data fetching
                lblMessage.Text = "An error occurred while loading the faculty data: " + ex.Message;
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Visible = true;
            }
        }
    }

    // Helper function to resolve image path or use placeholder if not found
    public string ResolveImage(object image)
    {
        // Check if the ProfileImage is not null or empty
        string imagePath = image as string;

        if (string.IsNullOrEmpty(imagePath))
        {
            // If empty, return the path for a placeholder image
            return ResolveUrl("~/Images/placeholder.jpg");
        }
        else
        {
            // Otherwise, return the path for the profile image in the ~/Images folder
            return ResolveUrl("~/Images/" + imagePath);
        }
    }
}
