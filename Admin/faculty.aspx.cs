using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Admin_faculty : System.Web.UI.Page
{
    // Connection string for database
    private string connectionString = (@"Data Source=.\SQLEXPRESS;AttachDbFilename=E:\College\App_Data\Database.mdf;Integrated Security=True;User Instance=True");

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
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
                // SQL query to fetch faculty details along with profile image file name
                string query = "SELECT FacultyID, Name, Department, Qualification, Experience, ProfileImage FROM BCA_Faculty";
                SqlDataAdapter da = new SqlDataAdapter(query, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);

                // Check if data is returned
                if (dt.Rows.Count > 0)
                {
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
                lblMessage.Text = "An error occurred while loading the faculty data: " + ex.Message;
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Visible = true;
            }
        }
    }

    // Handle Edit and Delete button commands in the Repeater
    protected void rptFaculty_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        int facultyId = Convert.ToInt32(e.CommandArgument);

        if (e.CommandName == "Edit")
        {
            // Redirect to Edit page with FacultyID as a query parameter
            Response.Redirect("EditFaculty.aspx?FacultyID=" + facultyId);
        }

        if (e.CommandName == "Delete")
        {
            // Delete the faculty record
            DeleteFaculty(facultyId);
            // Reload the data after deletion
            LoadFacultyData();
        }
    }

    // Method to delete a faculty record from the database
    private void DeleteFaculty(int facultyId)
    {
        try
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "DELETE FROM BCA_Faculty WHERE FacultyID = @FacultyID";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@FacultyID", facultyId);
                    conn.Open();
                    cmd.ExecuteNonQuery();
                }
            }

            // Successfully deleted message
            lblMessage.Text = "Faculty record deleted successfully!";
            lblMessage.ForeColor = System.Drawing.Color.Green;
            lblMessage.Visible = true;
        }
        catch (Exception ex)
        {
            // Display error if deletion fails
            lblMessage.Text = "An error occurred while deleting the faculty record: " + ex.Message;
            lblMessage.ForeColor = System.Drawing.Color.Red;
            lblMessage.Visible = true;
        }
    }

    // Event handler for the "Add New Faculty" button
    protected void btnAddFaculty_Click(object sender, EventArgs e)
    {
        // Redirect to the page where the faculty can be added
        Response.Redirect("AddFaculty.aspx");
    }
}
