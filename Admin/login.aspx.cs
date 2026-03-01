using System;
using System.Data.SqlClient;

public partial class client_login : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // Generate a random CAPTCHA question
            Random rand = new Random();
            int num1 = rand.Next(1, 10);
            int num2 = rand.Next(1, 10);
            string captchaQuestion = num1.ToString() + " + " + num2.ToString() + " = ?";
            int captchaAnswer = num1 + num2;

            // Set the CAPTCHA question label
            lblCaptchaQuestion.Text = captchaQuestion;
            // Store the correct answer in a hidden field
            hfCaptchaAnswer.Value = captchaAnswer.ToString();
        }
    }

    protected void btnLogin_Click(object sender, EventArgs e)
    {
        // Validate CAPTCHA answer
        int enteredCaptcha;
        if (int.TryParse(txtCaptcha.Text, out enteredCaptcha))
        {
            if (enteredCaptcha.ToString() != hfCaptchaAnswer.Value)
            {
                // CAPTCHA is incorrect
                Response.Write("<script>alert('Incorrect CAPTCHA answer. Please try again.');</script>");
                return; // Stop further processing if CAPTCHA fails
            }
        }
        else
        {
            Response.Write("<script>alert('Please enter a valid number for the CAPTCHA.');</script>");
            return; // Stop further processing if CAPTCHA input is invalid
        }

        // Proceed with the login process
        string username = txtUsername.Text;
        string password = txtPassword.Text;

        // Specify the connection string
        string connectionString = @"Data Source=.\SQLEXPRESS;AttachDbFilename=E:\College\App_Data\Database.mdf;Integrated Security=True;User Instance=True";

        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            try
            {
                conn.Open();
                string query = "SELECT COUNT(*) FROM register WHERE Username = @Username AND Password = @Password";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Username", username);
                    cmd.Parameters.AddWithValue("@Password", password); // Ideally, use hashed password

                    int userCount = (int)cmd.ExecuteScalar();

                    if (userCount > 0)
                    {
                        // Credentials are correct, redirect to the dashboard page
                        Response.Redirect("dashboard.aspx");
                    }
                    else
                    {
                        // Display error if credentials are incorrect
                        Response.Write("<script>alert('Invalid username or password. Please try again.');</script>");
                    }
                }
            }
            catch (Exception ex)
            {
                // Handle exception (log it, display error message, etc.)
                Response.Write("<script>alert('Error: " + ex.Message + "');</script>");
            }
        }
    }
}
