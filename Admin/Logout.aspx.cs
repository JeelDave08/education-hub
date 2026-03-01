using System;
using System.Web;

public partial class Admin_Logout : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        // Clear session data
        Session.Clear();   // Clears all session data
        Session.Abandon(); // Ends the session

        // Optional: Clear cookies if you are using cookies for authentication
        // Response.Cookies["YourCookieName"].Expires = DateTime.Now.AddDays(-1);

        // Redirect to the login page after logout
        Response.Redirect("http://localhost:49240/College/adminlogin.aspx"); // Absolute URL
    }
}
