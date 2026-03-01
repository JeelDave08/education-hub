using System;
using System.Data.SqlClient;

public partial class client_register : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        string name = txtName.Text;
        string username = txtUsername.Text;
        string password = txtPassword.Text;
        string gender = rblGender.SelectedValue;
        string course = ddlCourse.SelectedValue;

        // Directly specify the connection string
        string connectionString = (@"Data Source=.\SQLEXPRESS;AttachDbFilename=E:\College\App_Data\Database.mdf;Integrated Security=True;User Instance=True");

        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            try
            {
                conn.Open();
                string query = "INSERT INTO register (Name, Username, Password, Gender, Course) VALUES (@Name, @Username, @Password, @Gender, @Course)";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Name", name);
                    cmd.Parameters.AddWithValue("@Username", username);
                    cmd.Parameters.AddWithValue("@Password", password); // Ideally, use hashed password
                    cmd.Parameters.AddWithValue("@Gender", gender);
                    cmd.Parameters.AddWithValue("@Course", course);

                    cmd.ExecuteNonQuery();
                }

                // Redirect to login page after successful registration
                Response.Redirect("login.aspx"); // Replace "login.aspx" with your actual login page path
            }
            catch (Exception ex)
            {
                // Handle exception (log it, display error message, etc.)
                Response.Write("Error: " + ex.Message);
            }
        }
    }
}
