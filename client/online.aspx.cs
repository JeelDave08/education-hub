using System;
using System.Data.SqlClient;

public partial class client_online : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        // You can add any other initialization logic here if needed
    }

    protected void ddlCourse_SelectedIndexChanged(object sender, EventArgs e)
    {
        // Get the selected course
        string selectedCourse = ddlCourse.SelectedValue;

        // Set fees based on the selected course
        switch (selectedCourse)
        {
            case "BCA":
                txtFees.Text = "50000";  // Example fee for BCA
                break;
            case "MCA":
                txtFees.Text = "60000";  // Example fee for MCA
                break;
            case "MBA":
                txtFees.Text = "70000";  // Example fee for MBA
                break;
            case "BBA":
                txtFees.Text = "40000";  // Example fee for BBA
                break;
            default:
                txtFees.Text = "";  // Clear fee if no course is selected
                break;
        }
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        // Retrieve the form data
        string fullName = txtName.Text;
        string email = txtEmail.Text;
        string phone = txtPhone.Text;
        string course = ddlCourse.SelectedValue;
        string address = txtAddress.Text;
        decimal fees = decimal.Parse(txtFees.Text); // Convert the fee to decimal

        // Directly specify the connection string here
        string connectionString = @"Data Source=.\SQLEXPRESS;AttachDbFilename=E:\College\App_Data\Database.mdf;Integrated Security=True;User Instance=True";
        // SQL query to insert data into the database
        string query = "INSERT INTO Admission (FullName, Email, Phone, Course, Address, Fees) " +
                       "VALUES (@FullName, @Email, @Phone, @Course, @Address, @Fees)";

        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                // Add parameters to the SQL query
                cmd.Parameters.AddWithValue("@FullName", fullName);
                cmd.Parameters.AddWithValue("@Email", email);
                cmd.Parameters.AddWithValue("@Phone", phone);
                cmd.Parameters.AddWithValue("@Course", course);
                cmd.Parameters.AddWithValue("@Address", address);
                cmd.Parameters.AddWithValue("@Fees", fees);

                try
                {
                    // Open the connection and execute the insert query
                    conn.Open();
                    cmd.ExecuteNonQuery();
                    // Optionally, display a success message or redirect after insertion
                    Response.Write("<script>alert('Admission form submitted successfully.');</script>");
                }
                catch (Exception ex)
                {
                    // Handle the error (e.g., log it, show message to user)
                    Response.Write("<script>alert('Error: " + ex.Message + "');</script>");
                }
            }
        }
    }
}
