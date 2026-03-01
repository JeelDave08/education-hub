using System;
using System.Data.SqlClient;

namespace client
{
    public partial class client_login : System.Web.UI.Page
    {
        private Random random = new Random(); // To generate random CAPTCHA questions

        protected void Page_Load(object sender, EventArgs e)
        {
            // Generate a random CAPTCHA question and answer on page load (only if it's the first time)
            if (!IsPostBack)
            {
                GenerateCaptcha();  // Generate a new CAPTCHA question on first load
            }
        }

        // Method to generate a random CAPTCHA question and answer
        private void GenerateCaptcha()
        {
            // Define a set of simple math questions and their answers
            string[] questions = new string[]
            {
                "What is 3 + 4?",
                "What is 7 - 2?",
                "What is 5 + 6?",
                "What is 8 - 3?",
                "What is 2 + 9?"
            };

            // Define the answers corresponding to the above questions
            string[] answers = new string[]
            {
                "7", // Answer to "What is 3 + 4?"
                "5", // Answer to "What is 7 - 2?"
                "11", // Answer to "What is 5 + 6?"
                "5", // Answer to "What is 8 - 3?"
                "11" // Answer to "What is 2 + 9?"
            };

            // Generate a random index to select a question and answer
            int index = random.Next(questions.Length);

            // Set the CAPTCHA question and store the correct answer in a hidden field
            lblCaptchaQuestion.Text = questions[index];
            hfCaptchaAnswer.Value = answers[index];
        }

        // Event handler for the Login button click
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string username = txtUsername.Text;
            string password = txtPassword.Text;
            string captchaAnswer = txtCaptcha.Text;

            // Validate CAPTCHA
            if (captchaAnswer != hfCaptchaAnswer.Value)
            {
                // Show an error message for invalid CAPTCHA
                lblCaptchaQuestion.Text = "Invalid CAPTCHA!";
                GenerateCaptcha(); // Generate a new CAPTCHA after invalid attempt
                return;
            }

            // Now, check username and password against the database
            string connectionString = (@"Data Source=.\SQLEXPRESS;AttachDbFilename=E:\College\App_Data\Database.mdf;Integrated Security=True;User Instance=True");

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                try
                {
                    conn.Open();
                    string query = "SELECT COUNT(*) FROM register WHERE Username = @Username AND Password = @Password";

                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@Username", username);
                        cmd.Parameters.AddWithValue("@Password", password);

                        int result = Convert.ToInt32(cmd.ExecuteScalar());

                        if (result > 0)
                        {
                            // If credentials are correct, redirect to HomePage or another page
                            Response.Redirect("dashboard.aspx");
                        }
                        else
                        {
                            // Show an error message for incorrect username or password
                            lblCaptchaQuestion.Text = "Invalid username or password!";
                            GenerateCaptcha(); // Generate a new CAPTCHA after invalid login attempt
                        }
                    }
                }
                catch (Exception ex)
                {
                    // Handle any errors during the connection or query execution
                    lblCaptchaQuestion.Text = "Error: " + ex.Message;
                    GenerateCaptcha(); // Generate a new CAPTCHA if there's an error
                }
            }
        }
    }
}
