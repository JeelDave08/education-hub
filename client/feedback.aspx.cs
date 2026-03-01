using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

public partial class client_feedback : Page
{
    // Define the connection string (replace with your actual database connection string)
    private string connectionString = @"Data Source=.\SQLEXPRESS;AttachDbFilename=E:\College\App_Data\Database.mdf;Integrated Security=True;User Instance=True";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // Load previous feedbacks when the page is first loaded
            LoadFeedbacks();
        }
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        // Get the feedback and rating from the form controls
        string feedbackText = txtFeedback.Text.Trim();
        int rating = int.Parse(ratingDropDown.SelectedValue);

        // Check if fields are valid
        if (string.IsNullOrEmpty(feedbackText) || rating == 0)
        {
            Response.Write("<script>alert('Please provide valid feedback and rating.');</script>");
            return;
        }

        // Insert feedback into the database
        if (SaveFeedbackToDatabase(feedbackText, rating))
        {
            // Show thank you message with animation (by calling JavaScript function)
            ClientScript.RegisterStartupScript(this.GetType(), "showThankYou", "showThankYouMessage();", true);

            // Clear the form after submission
            txtFeedback.Text = string.Empty;
            ratingDropDown.SelectedIndex = 0;

            // Reload feedback list
            LoadFeedbacks();
        }
        else
        {
            // Show error message if insertion fails
            Response.Write("<script>alert('There was an error submitting your feedback. Please try again.');</script>");
        }
    }

    // Method to save feedback into the database
    private bool SaveFeedbackToDatabase(string feedbackText, int rating)
    {
        try
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "INSERT INTO Feedback (FeedbackText, Rating) VALUES (@FeedbackText, @Rating)";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@FeedbackText", feedbackText);
                cmd.Parameters.AddWithValue("@Rating", rating);

                conn.Open();
                int rowsAffected = cmd.ExecuteNonQuery();  // Execute the insert command

                // Check if the insert was successful
                return rowsAffected > 0;
            }
        }
        catch (Exception ex)
        {
            // Log the error or use another error-handling strategy
            Response.Write("<script>alert('Error inserting feedback: " + ex.Message + "');</script>");
            return false;
        }
    }

    // Method to load previous feedbacks
    private void LoadFeedbacks()
    {
        try
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "SELECT FeedbackText, Rating FROM Feedback";
                SqlDataAdapter da = new SqlDataAdapter(query, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);

                // Check if data is returned
                if (dt.Rows.Count > 0)
                {
                    rptFeedbacks.DataSource = dt;
                    rptFeedbacks.DataBind();
                }
            }
        }
        catch (Exception ex)
        {
            // Handle any error while loading feedback
            Response.Write("<script>alert('Error loading feedbacks: " + ex.Message + "');</script>");
        }
    }

    // Method to display star ratings
    protected string GetStars(int rating)
    {
        string stars = new string('★', rating) + new string('☆', 5 - rating);
        return stars;
    }
}
