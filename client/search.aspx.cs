using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class client_search : System.Web.UI.Page
{
    string connectionString = @"Data Source=.\SQLEXPRESS;AttachDbFilename=E:\College\App_Data\Database.mdf;Integrated Security=True;User Instance=True"; // Replace with your actual connection string.

    protected void Page_Load(object sender, EventArgs e)
    {
        // Page load logic (if needed)
    }

    // Event handler for btnSearch button click
    protected void btnSearch_Click(object sender, EventArgs e)
    {
        string studentID = txtSearchStudentID.Text.Trim(); // Get the entered student ID

        if (string.IsNullOrEmpty(studentID))
        {
            lblError.Text = "Please enter a Student ID.";
            lblError.Visible = true;
            lblSearchMessage.Visible = false;
            return;
        }

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            string query = "SELECT StudentID, Name, Email, MobileNo, Address, Field FROM Students WHERE StudentID = @StudentID";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@StudentID", studentID);

            try
            {
                con.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.HasRows)
                {
                    GridViewStudent.DataSource = reader;
                    GridViewStudent.DataBind();
                    GridViewStudent.Visible = true; // Show GridView if data found
                    lblSearchMessage.Text = "Student found!";
                    lblSearchMessage.Visible = true;
                    lblError.Visible = false;
                }
                else
                {
                    GridViewStudent.Visible = false; // Hide GridView if no data
                    lblSearchMessage.Visible = false;
                    lblError.Text = "No student found with the given Student ID.";
                    lblError.Visible = true;
                }
            }
            catch (Exception ex)
            {
                lblError.Text = "An error occurred: " + ex.Message;
                lblError.Visible = true;
            }
        }
    }
}
