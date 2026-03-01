using System;
using System.Data.SqlClient;
using System.IO;

public partial class Admin_AddFaculty : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        // Page load logic (if needed)
    }

    protected void btnAddFaculty_Click(object sender, EventArgs e)
    {
        // Collect form data
        string name = txtName.Text.Trim();
        string department = txtDepartment.Text.Trim();
        string qualification = txtQualification.Text.Trim();
        string experience = txtExperience.Text.Trim();

        // Ensure that none of the fields are empty
        if (string.IsNullOrEmpty(name) || string.IsNullOrEmpty(department) ||
            string.IsNullOrEmpty(qualification) || string.IsNullOrEmpty(experience))
        {
            lblMessage.Text = "All fields are required.";
            lblMessage.Visible = true;
            return;
        }

        // Check if an image was uploaded
        string imageFileName = string.Empty;
        if (fileProfileImage.HasFile)
        {
            try
            {
                // Get the file extension and ensure it's an image
                string fileExtension = Path.GetExtension(fileProfileImage.FileName).ToLower();
                if (fileExtension == ".jpg" || fileExtension == ".jpeg" || fileExtension == ".png" || fileExtension == ".gif")
                {
                    // Create a unique file name (using current timestamp)
                    imageFileName = DateTime.Now.Ticks.ToString() + ".jpg"; // Force the file to be saved as a .jpg

                    // Path to save the image (the Images folder should be in the root of your project)
                    string imagePath = Server.MapPath("~/Images/" + imageFileName);

                    // Save the image to the Images folder
                    fileProfileImage.SaveAs(imagePath);
                }
                else
                {
                    lblMessage.Text = "Invalid file type. Please upload an image (JPG, PNG, or GIF).";
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                    lblMessage.Visible = true;
                    return;
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error uploading image: " + ex.Message;
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Visible = true;
                return;
            }
        }

        // Connection string (update with your actual connection details)
        string connectionString = @"Data Source=.\SQLEXPRESS;AttachDbFilename=E:\College\App_Data\Database.mdf;Integrated Security=True;User Instance=True";

        try
        {
            // Create a SQL connection and insert the faculty details along with the image file name
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "INSERT INTO BCA_Faculty (Name, Department, Qualification, Experience, ProfileImage) " +
                               "VALUES (@Name, @Department, @Qualification, @Experience, @ProfileImage)";

                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@Name", name);
                cmd.Parameters.AddWithValue("@Department", department);
                cmd.Parameters.AddWithValue("@Qualification", qualification);
                cmd.Parameters.AddWithValue("@Experience", experience);

                // Add the profile image file name (if available) to the database
                if (!string.IsNullOrEmpty(imageFileName))
                {
                    cmd.Parameters.AddWithValue("@ProfileImage", imageFileName);
                }
                else
                {
                    cmd.Parameters.AddWithValue("@ProfileImage", DBNull.Value); // Null if no image
                }

                conn.Open();
                int rowsAffected = cmd.ExecuteNonQuery();

                if (rowsAffected > 0)
                {
                    lblMessage.Text = "Faculty added successfully!";
                    lblMessage.ForeColor = System.Drawing.Color.Green;
                    lblMessage.Visible = true;

                    // Optionally, redirect after successful addition
                    Response.Redirect("faculty.aspx");
                }
                else
                {
                    lblMessage.Text = "Error: Faculty could not be added.";
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                    lblMessage.Visible = true;
                }
            }
        }
        catch (Exception ex)
        {
            lblMessage.Text = "An error occurred: " + ex.Message;
            lblMessage.ForeColor = System.Drawing.Color.Red;
            lblMessage.Visible = true;
        }
    }
}
