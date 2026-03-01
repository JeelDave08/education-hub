using System;
using System.Data.SqlClient;
using System.IO;

public partial class Admin_editfaculty : System.Web.UI.Page
{
    private string connectionString = (@"Data Source=.\SQLEXPRESS;AttachDbFilename=E:\College\App_Data\Database.mdf;Integrated Security=True;User Instance=True");

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // Declare facultyId outside of the TryParse block
            int facultyId = 0;

            // Check if FacultyID is passed in the query string and is a valid number
            if (Request.QueryString["FacultyID"] != null && int.TryParse(Request.QueryString["FacultyID"], out facultyId))
            {
                // Load faculty details if FacultyID is valid
                LoadFacultyDetails(facultyId);
            }
            else
            {
                lblMessage.Text = "Faculty ID is missing or invalid.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Visible = true;
                Response.Redirect("faculty.aspx");
            }
        }
    }

    // Load faculty details based on FacultyID
    private void LoadFacultyDetails(int facultyId)
    {
        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            string query = "SELECT * FROM BCA_Faculty WHERE FacultyID = @FacultyID";
            SqlCommand cmd = new SqlCommand(query, conn);
            cmd.Parameters.AddWithValue("@FacultyID", facultyId);
            conn.Open();

            SqlDataReader reader = cmd.ExecuteReader();
            if (reader.Read())
            {
                txtName.Text = reader["Name"].ToString();
                txtDepartment.Text = reader["Department"].ToString();
                txtQualification.Text = reader["Qualification"].ToString();
                txtExperience.Text = reader["Experience"].ToString();
            }
            else
            {
                lblMessage.Text = "Faculty not found.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Visible = true;
            }
        }
    }

    // Save the changes made to faculty details
    protected void btnSave_Click(object sender, EventArgs e)
    {
        int facultyId = Convert.ToInt32(Request.QueryString["FacultyID"]);

        // Handle profile image upload (if any)
        string profileImage = null;
        if (fileProfileImage.HasFile)
        {
            profileImage = Path.GetFileName(fileProfileImage.PostedFile.FileName);
            string savePath = Server.MapPath("~/Images/") + profileImage;
            fileProfileImage.SaveAs(savePath);
        }

        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            string query = "UPDATE BCA_Faculty SET Name = @Name, Department = @Department, Qualification = @Qualification, Experience = @Experience, ProfileImage = @ProfileImage WHERE FacultyID = @FacultyID";
            SqlCommand cmd = new SqlCommand(query, conn);
            cmd.Parameters.AddWithValue("@FacultyID", facultyId);
            cmd.Parameters.AddWithValue("@Name", txtName.Text.Trim());
            cmd.Parameters.AddWithValue("@Department", txtDepartment.Text.Trim());
            cmd.Parameters.AddWithValue("@Qualification", txtQualification.Text.Trim());
            cmd.Parameters.AddWithValue("@Experience", txtExperience.Text.Trim());
            cmd.Parameters.AddWithValue("@ProfileImage", profileImage);

            conn.Open();
            cmd.ExecuteNonQuery();
        }

        lblMessage.Text = "Faculty details updated successfully!";
        lblMessage.ForeColor = System.Drawing.Color.Green;
        lblMessage.Visible = true;
    }
}
