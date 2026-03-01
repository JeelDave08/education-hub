using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class Admin_BBA : System.Web.UI.Page
{
    // Connection string to the database
    private string connectionString = @"Data Source=.\SQLEXPRESS;AttachDbFilename=E:\College\App_Data\Database.mdf;Integrated Security=True;User Instance=True";

    // This event fires when the page is loaded
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindGrid();
        }
    }

    // Method to bind data to GridView
    private void BindGrid()
    {
        try
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "SELECT CourseID, CourseName, Semester, SubjectName FROM BBA";
                SqlDataAdapter da = new SqlDataAdapter(query, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);

                GridViewCourses.DataSource = dt;
                GridViewCourses.DataBind();
            }
        }
        catch (Exception ex)
        {
            lblErrorMessage.Text = "Error while fetching data: " + ex.Message;
            lblErrorMessage.Visible = true;
        }
    }

    // Method to handle adding a new course
    protected void btnAddCourse_Click(object sender, EventArgs e)
    {
        try
        {
            string courseName = txtCourseName.Text;
            string semester = ddlSemester.SelectedItem.Text;
            string subjectName = txtSubjectName.Text;

            string query = "INSERT INTO BBA (CourseName, Semester, SubjectName) VALUES (@CourseName, @Semester, @SubjectName)";
            SqlParameter[] parameters = {
                new SqlParameter("@CourseName", courseName),
                new SqlParameter("@Semester", semester),
                new SqlParameter("@SubjectName", subjectName)
            };

            ExecuteNonQuery(query, parameters);

            // Rebind the grid after adding a new course
            BindGrid();
        }
        catch (Exception ex)
        {
            lblErrorMessage.Text = "Error while adding course: " + ex.Message;
            lblErrorMessage.Visible = true;
        }
    }

    // Handle RowEditing event
    protected void GridViewCourses_RowEditing(object sender, GridViewEditEventArgs e)
    {
        try
        {
            GridViewCourses.EditIndex = e.NewEditIndex;
            BindGrid();
        }
        catch (Exception ex)
        {
            lblErrorMessage.Text = "Error during row edit: " + ex.Message;
            lblErrorMessage.Visible = true;
        }
    }

    // Handle RowUpdating event
    protected void GridViewCourses_RowUpdating(object sender, GridViewUpdateEventArgs e)
    {
        try
        {
            int courseId = Convert.ToInt32(GridViewCourses.DataKeys[e.RowIndex].Value);

            TextBox txtCourseName = (TextBox)GridViewCourses.Rows[e.RowIndex].FindControl("txtCourseNameEdit");
            DropDownList ddlSemester = (DropDownList)GridViewCourses.Rows[e.RowIndex].FindControl("ddlSemesterEdit");
            TextBox txtSubjectName = (TextBox)GridViewCourses.Rows[e.RowIndex].FindControl("txtSubjectNameEdit");

            if (txtCourseName != null && ddlSemester != null && txtSubjectName != null)
            {
                string courseName = txtCourseName.Text;
                string semester = ddlSemester.SelectedValue;
                string subjectName = txtSubjectName.Text;

                string query = "UPDATE BBA SET CourseName = @CourseName, Semester = @Semester, SubjectName = @SubjectName WHERE CourseID = @CourseID";
                SqlParameter[] parameters = {
                    new SqlParameter("@CourseName", courseName),
                    new SqlParameter("@Semester", semester),
                    new SqlParameter("@SubjectName", subjectName),
                    new SqlParameter("@CourseID", courseId)
                };

                ExecuteNonQuery(query, parameters);

                GridViewCourses.EditIndex = -1;
                BindGrid();
            }
            else
            {
                lblErrorMessage.Text = "Error: One or more controls were not found.";
                lblErrorMessage.Visible = true;
            }
        }
        catch (Exception ex)
        {
            lblErrorMessage.Text = "Error while updating course: " + ex.Message;
            lblErrorMessage.Visible = true;
        }
    }

    // Handle RowDeleting event
    protected void GridViewCourses_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        try
        {
            int courseId = Convert.ToInt32(GridViewCourses.DataKeys[e.RowIndex].Value);

            string query = "DELETE FROM BBA WHERE CourseID = @CourseID";
            SqlParameter[] parameters = {
                new SqlParameter("@CourseID", courseId)
            };

            ExecuteNonQuery(query, parameters);

            // Rebind the grid after deletion
            BindGrid();
        }
        catch (Exception ex)
        {
            lblErrorMessage.Text = "Error while deleting course: " + ex.Message;
            lblErrorMessage.Visible = true;
        }
    }

    // Helper function to execute SQL commands (Insert, Update, Delete)
    private void ExecuteNonQuery(string query, SqlParameter[] parameters)
    {
        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            SqlCommand cmd = new SqlCommand(query, conn);
            cmd.Parameters.AddRange(parameters);
            conn.Open();
            cmd.ExecuteNonQuery();
            conn.Close();
        }
    }
}
