using System;
using System.Data.SqlClient;

public partial class Admin_AddStudent : System.Web.UI.Page
{
    private string connectionString = (@"Data Source=.\SQLEXPRESS;AttachDbFilename=E:\College\App_Data\Database.mdf;Integrated Security=True;User Instance=True");

    protected void Page_Load(object sender, EventArgs e)
    {
        // Any logic needed on page load
    }

    // Event handler for the "Add Student" button click
    protected void btnAddStudent_Click(object sender, EventArgs e)
    {
        // Collect data from form fields
        string name = txtName.Text.Trim();
        string email = txtEmail.Text.Trim();
        string mobileNo = txtMobileNo.Text.Trim();
        string address = txtAddress.Text.Trim();
        string field = ddlField.SelectedValue.Trim();  // Dropdown for the field

        // Validate the required fields
        if (string.IsNullOrEmpty(name) || string.IsNullOrEmpty(email) || string.IsNullOrEmpty(mobileNo) ||
            string.IsNullOrEmpty(address) || string.IsNullOrEmpty(field))
        {
            lblMessage.Text = "All fields are required.";
            lblMessage.ForeColor = System.Drawing.Color.Red;
            lblMessage.Visible = true;
            return;
        }

        // Generate the Enrollment Number dynamically
        string enrollmentNo = GenerateEnrollmentNo(field);

        // Insert the student data into the database (without profile image)
        try
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "INSERT INTO Students (Name, Email, MobileNo, Address, Field, EnrollmentNo) " +
                               "VALUES (@Name, @Email, @MobileNo, @Address, @Field, @EnrollmentNo)";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@Name", name);
                cmd.Parameters.AddWithValue("@Email", email);
                cmd.Parameters.AddWithValue("@MobileNo", mobileNo);
                cmd.Parameters.AddWithValue("@Address", address);
                cmd.Parameters.AddWithValue("@Field", field);
                cmd.Parameters.AddWithValue("@EnrollmentNo", enrollmentNo);

                conn.Open();
                int rowsAffected = cmd.ExecuteNonQuery();

                if (rowsAffected > 0)
                {
                    lblMessage.Text = "Student added successfully!";
                    lblMessage.ForeColor = System.Drawing.Color.Green;
                    lblMessage.Visible = true;

                    // Optionally, redirect after successful addition
                    Response.Redirect("student.aspx");
                }
                else
                {
                    lblMessage.Text = "Error: Student could not be added.";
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

    // Method to generate the enrollment number dynamically
    private string GenerateEnrollmentNo(string field)
    {
        string prefix = string.Empty;
        switch (field.ToUpper())
        {
            case "BCA":
                prefix = "bca";
                break;
            case "BBA":
                prefix = "bba";
                break;
            case "BA":
                prefix = "ba";
                break;
            case "BCOM":
                prefix = "bcom";
                break;
            default:
                prefix = "unknown";
                break;
        }

        // Get the last used enrollment number from the database
        int lastEnrollmentNo = GetLastEnrollmentNumber(prefix);

        // Increment the last number by 1 to generate the new enrollment number
        int newEnrollmentNo = lastEnrollmentNo + 1;

        // Format the enrollment number with leading zeroes if necessary
        string formattedEnrollmentNo = prefix + newEnrollmentNo.ToString("D3"); // Example: bca001, bca002, etc.

        return formattedEnrollmentNo;
    }

    // Method to get the last enrollment number used for the given prefix
    private int GetLastEnrollmentNumber(string prefix)
    {
        int lastEnrollmentNo = 0;

        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            string query = "SELECT TOP 1 EnrollmentNo FROM Students WHERE EnrollmentNo LIKE @Prefix ORDER BY EnrollmentNo DESC";
            SqlCommand cmd = new SqlCommand(query, conn);
            cmd.Parameters.AddWithValue("@Prefix", prefix + "%");

            try
            {
                conn.Open();
                object result = cmd.ExecuteScalar();

                if (result != null)
                {
                    // Extract the numeric part of the enrollment number and convert it to int
                    string enrollmentNo = result.ToString();
                    string numericPart = enrollmentNo.Substring(prefix.Length);
                    lastEnrollmentNo = int.Parse(numericPart);
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error fetching last enrollment number: " + ex.Message;
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Visible = true;
            }
        }

        return lastEnrollmentNo;
    }
}
