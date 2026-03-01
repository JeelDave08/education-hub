using System;

public partial class adminlogin : System.Web.UI.Page
{
    // Define the valid users and passwords
    private readonly string[] validUsers = { "jeel", "disha", "dipali" };
    private readonly string[] validPasswords = { "3183", "2012", "2005" };

    protected void Page_Load(object sender, EventArgs e)
    {
        // Hide error message initially
        lblErrorMessage.Visible = false;
    }

    // Handle the login button click event
    protected void btnLogin_Click(object sender, EventArgs e)
    {
        string username = txtUsername.Value;
        string password = txtPassword.Value;

        // Check if the entered username and password are valid
        bool isValidUser = false;

        for (int i = 0; i < validUsers.Length; i++)
        {
            if (username == validUsers[i] && password == validPasswords[i])
            {
                isValidUser = true;
                break;
            }
        }

        // If valid credentials, redirect to the admin page
        if (isValidUser)
        {
            // Redirect to Admin Home page
            Response.Redirect("~/Admin/home.aspx");
        }
        else
        {
            // Display error message for invalid login
            lblErrorMessage.Visible = true;
        }
    }
}
