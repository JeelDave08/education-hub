using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class Admin_student : System.Web.UI.Page
{
    string connectionString = @"Data Source=.\SQLEXPRESS;AttachDbFilename=E:\College\App_Data\Database.mdf;Integrated Security=True;User Instance=True"; // Update with your actual connection string.

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindStudentData();
        }
    }

    // Bind data to the GridView
    private void BindStudentData()
    {
        using (SqlConnection con = new SqlConnection(connectionString))
        {
            string query = "SELECT StudentID, Name, Email, MobileNo, Address, Field FROM Students"; // Removed EnrollmentNo
            SqlDataAdapter da = new SqlDataAdapter(query, con);
            DataTable dt = new DataTable();
            da.Fill(dt);
            GridViewStudents.DataSource = dt;
            GridViewStudents.DataBind();
        }
    }

    // Add new student
    protected void btnSave_Click(object sender, EventArgs e)
    {
        // Ensure a valid field is selected
        if (ddlField.SelectedIndex == 0)
        {
            lblMessage.Text = "Please select a valid field.";
            lblMessage.ForeColor = System.Drawing.Color.Red;
            lblMessage.Visible = true;
            return;
        }

        // Ensure all required fields are filled
        if (string.IsNullOrEmpty(txtName.Text) || string.IsNullOrEmpty(txtEmail.Text) || string.IsNullOrEmpty(txtMobileNo.Text))
        {
            lblMessage.Text = "Please fill all required fields.";
            lblMessage.ForeColor = System.Drawing.Color.Red;
            lblMessage.Visible = true;
            return;
        }

        string name = txtName.Text;
        string email = txtEmail.Text;
        string mobileNo = txtMobileNo.Text;
        string address = txtAddress.Text;
        string field = ddlField.SelectedValue;
        string studentID = GenerateStudentID(field);  // Generate Student ID based on the selected field

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            string query = "INSERT INTO Students (Name, Email, MobileNo, Address, Field, StudentID) VALUES (@Name, @Email, @MobileNo, @Address, @Field, @StudentID)";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@Name", name);
            cmd.Parameters.AddWithValue("@Email", email);
            cmd.Parameters.AddWithValue("@MobileNo", mobileNo);
            cmd.Parameters.AddWithValue("@Address", address);
            cmd.Parameters.AddWithValue("@Field", field);
            cmd.Parameters.AddWithValue("@StudentID", studentID);  // Use the generated Student ID

            try
            {
                con.Open();
                cmd.ExecuteNonQuery();
                lblMessage.Text = "Student added successfully.";
                lblMessage.ForeColor = System.Drawing.Color.Green;
                lblMessage.Visible = true;

                // Clear fields after saving
                ClearFields();
                BindStudentData();
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error: " + ex.Message;
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Visible = true;
            }
        }
    }

    // Generate Student ID based on the field
    private string GenerateStudentID(string field)
    {
        string prefix = "";
        string studentID = "";

        // Determine the prefix based on the field
        switch (field)
        {
            case "BCA":
                prefix = "BCA";
                break;
            case "BCOM":
                prefix = "BCOM";
                break;
            case "BBA":
                prefix = "BBA";
                break;
            default:
                prefix = "GEN"; // General or other case
                break;
        }

        // Get the last generated student ID for the same field to find the next sequential number
        string lastStudentID = GetLastStudentID(prefix);

        // Get the numerical part from the last student ID (if it exists)
        int lastNumber = 0;
        if (!string.IsNullOrEmpty(lastStudentID))
        {
            string numericPart = lastStudentID.Substring(prefix.Length); // Get the numeric part after the prefix
            int.TryParse(numericPart, out lastNumber); // Convert to integer
        }

        // Increment the number for the new student
        int newStudentNumber = lastNumber + 1;

        // Format the number to always be 3 digits (001, 002, 003, ...)
        string formattedNumber = newStudentNumber.ToString("D3");

        // Combine prefix and the formatted number
        studentID = prefix + formattedNumber;

        return studentID;
    }

    // Method to get the last student ID for the selected field from the database
    private string GetLastStudentID(string fieldPrefix)
    {
        string lastStudentID = "";

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            string query = "SELECT TOP 1 StudentID FROM Students WHERE Field = @Field ORDER BY StudentID DESC"; // Changed EnrollmentNo to StudentID
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@Field", fieldPrefix);

            try
            {
                con.Open();
                object result = cmd.ExecuteScalar();
                if (result != null)
                {
                    lastStudentID = result.ToString();
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error: " + ex.Message;
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Visible = true;
            }
        }

        return lastStudentID;
    }

    // Clear the fields after saving
    private void ClearFields()
    {
        txtName.Text = "";
        txtEmail.Text = "";
        txtMobileNo.Text = "";
        txtAddress.Text = "";
        ddlField.SelectedIndex = 0;
    }

    // Handle the DropDownList selection change event
    protected void ddlField_SelectedIndexChanged(object sender, EventArgs e)
    {
        // Optional logic to perform when a new field is selected
        lblMessage.Text = "Selected Field: " + ddlField.SelectedValue;
        lblMessage.ForeColor = System.Drawing.Color.Blue;
        lblMessage.Visible = true;
    }

    // GridView Row Editing event
    protected void GridViewStudents_RowEditing(object sender, GridViewEditEventArgs e)
    {
        GridViewStudents.EditIndex = e.NewEditIndex;
        BindStudentData();
    }

    // GridView Row Updating event
    protected void GridViewStudents_RowUpdating(object sender, GridViewUpdateEventArgs e)
    {
        string studentID = GridViewStudents.DataKeys[e.RowIndex].Value.ToString();
        string name = ((TextBox)GridViewStudents.Rows[e.RowIndex].FindControl("txtName")).Text;
        string email = ((TextBox)GridViewStudents.Rows[e.RowIndex].FindControl("txtEmail")).Text;
        string mobileNo = ((TextBox)GridViewStudents.Rows[e.RowIndex].FindControl("txtMobileNo")).Text;
        string address = ((TextBox)GridViewStudents.Rows[e.RowIndex].FindControl("txtAddress")).Text;
        string field = ((DropDownList)GridViewStudents.Rows[e.RowIndex].FindControl("ddlField")).SelectedValue;

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            string query = "UPDATE Students SET Name = @Name, Email = @Email, MobileNo = @MobileNo, Address = @Address, Field = @Field WHERE StudentID = @StudentID";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@Name", name);
            cmd.Parameters.AddWithValue("@Email", email);
            cmd.Parameters.AddWithValue("@MobileNo", mobileNo);
            cmd.Parameters.AddWithValue("@Address", address);
            cmd.Parameters.AddWithValue("@Field", field);
            cmd.Parameters.AddWithValue("@StudentID", studentID);

            try
            {
                con.Open();
                cmd.ExecuteNonQuery();
                GridViewStudents.EditIndex = -1;
                BindStudentData();
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error: " + ex.Message;
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Visible = true;
            }
        }
    }

    // GridView Row Canceling Edit event
    protected void GridViewStudents_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
    {
        GridViewStudents.EditIndex = -1;
        BindStudentData();
    }

    // GridView Row Deleting event
    protected void GridViewStudents_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        string studentID = GridViewStudents.DataKeys[e.RowIndex].Value.ToString();

        using (SqlConnection con = new SqlConnection(connectionString))
        {
            string query = "DELETE FROM Students WHERE StudentID = @StudentID";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@StudentID", studentID);

            try
            {
                con.Open();
                cmd.ExecuteNonQuery();
                BindStudentData();
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error: " + ex.Message;
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Visible = true;
            }
        }
    }

    // Cancel button click event to clear fields and hide cancel button
    protected void btnCancel_Click(object sender, EventArgs e)
    {
        // Clear all fields
        ClearFields();

        // Optionally hide the cancel button
        btnCancel.Visible = false;

        // Optionally reset or clear any labels/messages
        lblMessage.Visible = false;
    }
}
