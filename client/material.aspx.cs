using System;
using System.Web.UI;

public partial class client_material : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        // You can perform any initialization tasks here if needed.
    }

    protected void UploadButton_Click(object sender, EventArgs e)
    {
        // Check if the file is uploaded successfully
        if (fileUpload.HasFile)
        {
            string course = courseDropdown.SelectedValue;

            // Ensure that a course is selected
            if (string.IsNullOrEmpty(course))
            {
                statusLabel.Text = "Please select a course.";
                return;
            }

            try
            {
                // Define a path where you want to save the uploaded file based on the course selected
                string folderPath = Server.MapPath("~/UploadedFiles/" + course + "/");

                // Ensure the folder exists, if not, create it
                if (!System.IO.Directory.Exists(folderPath))
                {
                    System.IO.Directory.CreateDirectory(folderPath);
                }

                // Define the full path for the uploaded file
                string filePath = folderPath + fileUpload.FileName;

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
                // Handle any error that occurs during file upload
                statusLabel.Text = "Error: " + ex.Message;
            }
        }
        else
        {
            // If no file is selected, display an error message
            statusLabel.Text = "Please select a file to upload.";
        }
    }
}
