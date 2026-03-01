using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class Admin_BCOM : System.Web.UI.Page
{
    // Replace with your actual connection string
    string connectionString = (@"Data Source=.\SQLEXPRESS;AttachDbFilename=E:\College\App_Data\Database.mdf;Integrated Security=True;User Instance=True");

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindGridView();
        }
    }

    // Bind GridView to display course data
    private void BindGridView()
    {
        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM bcom", conn);
            DataTable dt = new DataTable();
            da.Fill(dt);
            GridViewCourses.DataSource = dt;
            GridViewCourses.DataBind();
        }
    }

    // Add course record
    protected void btnAddCourse_Click(object sender, EventArgs e)
    {
        string courseName = txtCourseName.Text.Trim();
        string semester = ddlSemester.SelectedValue;
        string subjectName = txtSubjectName.Text.Trim();

        // Validation check
        if (string.IsNullOrEmpty(courseName) || string.IsNullOrEmpty(semester) || string.IsNullOrEmpty(subjectName))
        {
            lblErrorMessage.Text = "Please fill all the fields.";
            lblErrorMessage.Visible = true;
            return;
        }

        try
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                SqlCommand cmd = new SqlCommand("INSERT INTO bcom (CourseName, Semester, SubjectName) VALUES (@CourseName, @Semester, @SubjectName)", conn);
                cmd.Parameters.Add("@CourseName", SqlDbType.NVarChar).Value = courseName;
                cmd.Parameters.Add("@Semester", SqlDbType.NVarChar).Value = semester;
                cmd.Parameters.Add("@SubjectName", SqlDbType.NVarChar).Value = subjectName;

                conn.Open();
                cmd.ExecuteNonQuery();
            }

            BindGridView(); // Refresh GridView after adding a course
        }
        catch (Exception ex)
        {
            lblErrorMessage.Text = "Error while adding course: " + ex.Message;
            lblErrorMessage.Visible = true;
        }
    }

    // Edit course record
    protected void GridViewCourses_RowEditing(object sender, GridViewEditEventArgs e)
    {
        GridViewCourses.EditIndex = e.NewEditIndex;
        BindGridView();
    }

    // Update course record
    protected void GridViewCourses_RowUpdating(object sender, GridViewUpdateEventArgs e)
    {
        string courseId = GridViewCourses.DataKeys[e.RowIndex].Value.ToString();
        string courseName = ((TextBox)GridViewCourses.Rows[e.RowIndex].FindControl("txtCourseNameEdit")).Text.Trim();
        string semester = ((DropDownList)GridViewCourses.Rows[e.RowIndex].FindControl("ddlSemesterEdit")).SelectedValue;
        string subjectName = ((TextBox)GridViewCourses.Rows[e.RowIndex].FindControl("txtSubjectNameEdit")).Text.Trim();

        // Validation check
        if (string.IsNullOrEmpty(courseName) || string.IsNullOrEmpty(semester) || string.IsNullOrEmpty(subjectName))
        {
            lblErrorMessage.Text = "Please fill all fields before updating.";
            lblErrorMessage.Visible = true;
            return;
        }

        try
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                SqlCommand cmd = new SqlCommand("UPDATE bcom SET CourseName = @CourseName, Semester = @Semester, SubjectName = @SubjectName WHERE CourseID = @CourseID", conn);
                cmd.Parameters.Add("@CourseID", SqlDbType.Int).Value = int.Parse(courseId);
                cmd.Parameters.Add("@CourseName", SqlDbType.NVarChar).Value = courseName;
                cmd.Parameters.Add("@Semester", SqlDbType.NVarChar).Value = semester;
                cmd.Parameters.Add("@SubjectName", SqlDbType.NVarChar).Value = subjectName;

                conn.Open();
                cmd.ExecuteNonQuery();
            }

            GridViewCourses.EditIndex = -1;
            BindGridView(); // Refresh GridView after updating
        }
        catch (Exception ex)
        {
            lblErrorMessage.Text = "Error while updating course: " + ex.Message;
            lblErrorMessage.Visible = true;
        }
    }

    // Delete course record
    protected void GridViewCourses_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        string courseId = GridViewCourses.DataKeys[e.RowIndex].Value.ToString();

        try
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                SqlCommand cmd = new SqlCommand("DELETE FROM bcom WHERE CourseID = @CourseID", conn);
                cmd.Parameters.Add("@CourseID", SqlDbType.Int).Value = int.Parse(courseId);

                conn.Open();
                cmd.ExecuteNonQuery();
            }

            BindGridView(); // Refresh GridView after deleting
        }
        catch (Exception ex)
        {
            lblErrorMessage.Text = "Error while deleting course: " + ex.Message;
            lblErrorMessage.Visible = true;
        }
    }
}
