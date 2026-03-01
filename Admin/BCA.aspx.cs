using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class Admin_BCA : System.Web.UI.Page
{
    protected string connString = (@"Data Source=.\SQLEXPRESS;AttachDbFilename=E:\College\App_Data\Database.mdf;Integrated Security=True;User Instance=True");

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindBCAData();
            PopulateSemesterDropDown();  // Populate the semester dropdown list
        }
    }

    // Bind the BCA data (course details)
    private void BindBCAData()
    {
        try
        {
            using (SqlConnection conn = new SqlConnection(connString))
            {
                SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM BCA", conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                GridViewBCA.DataSource = dt;
                GridViewBCA.DataBind();
            }
        }
        catch (Exception ex)
        {
            errorMessage.Text = "An error occurred while loading data: " + ex.Message;
            errorMessage.Visible = true;
        }
    }

    // Populate the Semester DropDownList with values
    private void PopulateSemesterDropDown()
    {
        try
        {
            ddlSemester.Items.Clear();
            ddlSemester.Items.Add(new ListItem("Select Semester", ""));
            ddlSemester.Items.Add(new ListItem("Sem1", "1"));
            ddlSemester.Items.Add(new ListItem("Sem2", "2"));
            ddlSemester.Items.Add(new ListItem("Sem3", "3"));
            ddlSemester.Items.Add(new ListItem("Sem4", "4"));
            ddlSemester.Items.Add(new ListItem("Sem5", "5"));
            ddlSemester.Items.Add(new ListItem("Sem6", "6"));
        }
        catch (Exception ex)
        {
            errorMessage.Text = "Error populating semester dropdown: " + ex.Message;
            errorMessage.Visible = true;
        }
    }

    // Add new course functionality
    protected void btnAddCourse_Click(object sender, EventArgs e)
    {
        string courseName = txtCourseName.Text.Trim();
        string semester = ddlSemester.SelectedValue;  // Get the selected value from the dropdown
        string subjectName = txtSubjectName.Text.Trim();

        if (string.IsNullOrEmpty(courseName) || string.IsNullOrEmpty(semester) || string.IsNullOrEmpty(subjectName))
        {
            errorMessage.Text = "All fields are required.";
            errorMessage.Visible = true;
            return;
        }

        try
        {
            using (SqlConnection conn = new SqlConnection(connString))
            {
                SqlCommand cmd = new SqlCommand("INSERT INTO BCA(CourseName, Semester, SubjectName) VALUES (@CourseName, @Semester, @SubjectName)", conn);
                cmd.Parameters.AddWithValue("@CourseName", courseName);
                cmd.Parameters.AddWithValue("@Semester", semester);
                cmd.Parameters.AddWithValue("@SubjectName", subjectName);
                conn.Open();
                cmd.ExecuteNonQuery();
            }

            // Reset fields and update GridView
            txtCourseName.Text = "";
            ddlSemester.SelectedIndex = 0;  // Reset to "Select Semester"
            txtSubjectName.Text = "";
            errorMessage.Visible = false;

            BindBCAData();  // Refresh data after adding
        }
        catch (Exception ex)
        {
            errorMessage.Text = "An error occurred while adding the course: " + ex.Message;
            errorMessage.Visible = true;
        }
    }

    // Update course functionality (inline editing without separate button click)
    protected void GridViewBCA_RowUpdating(object sender, GridViewUpdateEventArgs e)
    {
        try
        {
            // Get the CourseID of the selected row
            int courseID = Convert.ToInt32(GridViewBCA.DataKeys[e.RowIndex].Value);

            // Access the controls inside the GridView row and cast them correctly using FindControl
            TextBox txtCourseName = (TextBox)GridViewBCA.Rows[e.RowIndex].FindControl("txtCourseName");
            DropDownList ddlSemester = (DropDownList)GridViewBCA.Rows[e.RowIndex].FindControl("ddlSemester");
            TextBox txtSubjectName = (TextBox)GridViewBCA.Rows[e.RowIndex].FindControl("txtSubjectName");

            string courseName = txtCourseName.Text;
            string semester = ddlSemester.SelectedValue;
            string subjectName = txtSubjectName.Text;

            // Execute the update operation in the database
            using (SqlConnection conn = new SqlConnection(connString))
            {
                SqlCommand cmd = new SqlCommand("UPDATE BCA SET CourseName = @CourseName, Semester = @Semester, SubjectName = @SubjectName WHERE CourseID = @CourseID", conn);
                cmd.Parameters.AddWithValue("@CourseID", courseID);
                cmd.Parameters.AddWithValue("@CourseName", courseName);
                cmd.Parameters.AddWithValue("@Semester", semester);
                cmd.Parameters.AddWithValue("@SubjectName", subjectName);
                conn.Open();
                cmd.ExecuteNonQuery();
            }

            // Reset GridView editing mode and bind data
            GridViewBCA.EditIndex = -1;
            BindBCAData();  // Refresh data after update
        }
        catch (Exception ex)
        {
            errorMessage.Text = "An error occurred while updating the course: " + ex.Message;
            errorMessage.Visible = true;
        }
    }

    // Cancel inline editing functionality
    protected void GridViewBCA_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
    {
        GridViewBCA.EditIndex = -1;
        BindBCAData();
    }

    // Delete course functionality
    protected void GridViewBCA_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        try
        {
            // Get the CourseID of the selected row
            int courseID = Convert.ToInt32(GridViewBCA.DataKeys[e.RowIndex].Value);

            using (SqlConnection conn = new SqlConnection(connString))
            {
                SqlCommand cmd = new SqlCommand("DELETE FROM BCA WHERE CourseID = @CourseID", conn);
                cmd.Parameters.AddWithValue("@CourseID", courseID);
                conn.Open();
                cmd.ExecuteNonQuery();
            }

            BindBCAData();  // Refresh data after delete
        }
        catch (Exception ex)
        {
            errorMessage.Text = "An error occurred while deleting the course: " + ex.Message;
            errorMessage.Visible = true;
        }
    }

    // Enable inline editing by clicking on the row
    protected void GridViewBCA_RowEditing(object sender, GridViewEditEventArgs e)
    {
        // Set the EditIndex to the clicked row index
        GridViewBCA.EditIndex = e.NewEditIndex;
        BindBCAData();
    }
}
