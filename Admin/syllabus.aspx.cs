using System;
using System.Web.UI;
using System.IO;

public partial class Admin_syllabus : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            statusLabel.Text = "";
        }
    }

    protected void UploadButton_Click(object sender, EventArgs e)
    {
        // Check if a file has been uploaded
        if (fileUpload.HasFile)
        {
            string course = courseDropdown.SelectedValue;

            // Ensure that a course is selected
            if (string.IsNullOrEmpty(course))
            {
                statusLabel.Text = "Please select a course.";
                statusLabel.ForeColor = System.Drawing.Color.Red;
                return;
            }

            try
            {
                // Define the path to save the uploaded file based on the selected course
                string folderPath = Server.MapPath("~/UploadedFiles/" + course + "/");

                // Create the directory if it does not exist
                if (!Directory.Exists(folderPath))
                {
                    Directory.CreateDirectory(folderPath);
                }

                // Define the full path for the uploaded file
                string filePath = Path.Combine(folderPath, fileUpload.FileName);

                // Save the file to the server
                fileUpload.SaveAs(filePath);

                // Display the uploaded file name in the label
                uploadedFileLabel.Text = "File uploaded successfully: " + fileUpload.FileName;
                uploadedFileLabel.Visible = true;

                // Create a download link for the uploaded file
                fileLink.Text = "Click here to download the file: " + fileUpload.FileName;
                fileLink.NavigateUrl = "~/UploadedFiles/" + course + "/" + fileUpload.FileName;
                fileLink.Visible = true;

                // Update status label
                statusLabel.Text = "File uploaded successfully for " + course + "!";
                statusLabel.ForeColor = System.Drawing.Color.Green;
            }
            catch (Exception ex)
            {
                // Handle errors during file upload
                statusLabel.Text = "Error: " + ex.Message;
                statusLabel.ForeColor = System.Drawing.Color.Red;
            }
        }
        else
        {
            // If no file is selected, display an error message
            statusLabel.Text = "Please select a file to upload.";
            statusLabel.ForeColor = System.Drawing.Color.Red;
        }
    }

    protected void courseDropdown_SelectedIndexChanged(object sender, EventArgs e)
    {
        // Handle course selection change
        string selectedCourse = courseDropdown.SelectedValue;

        if (!string.IsNullOrEmpty(selectedCourse))
        {
            statusLabel.Text = "Selected Course: " + selectedCourse;
            statusLabel.ForeColor = System.Drawing.Color.Blue;
        }
        else
        {
            statusLabel.Text = "Please select a valid course.";
            statusLabel.ForeColor = System.Drawing.Color.Red;
        }
    }
}
