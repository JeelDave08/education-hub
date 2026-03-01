using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Admin_Attendance : System.Web.UI.Page
{
    // Database connection string (Replace with actual details)
    private string connString = @"Data Source=.\SQLEXPRESS;AttachDbFilename=E:\College\App_Data\Database.mdf;Integrated Security=True;User Instance=True";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            txtDate.Attributes["type"] = "date"; // Fix date issue
            LoadStudents();
            LoadAttendance();
        }
    }

    // Load students into dropdown
    private void LoadStudents()
    {
        try
        {
            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "SELECT StudentID, Name FROM students";
                SqlCommand cmd = new SqlCommand(query, conn);
                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                ddlStudents.DataSource = reader;
                ddlStudents.DataTextField = "Name";
                ddlStudents.DataValueField = "StudentID";
                ddlStudents.DataBind();
                reader.Close();
            }
        }
        catch (Exception ex)
        {
            lblMessage.Text = "Error loading students: " + ex.Message;
            lblMessage.ForeColor = System.Drawing.Color.Red;
        }
    }

    // Save attendance record
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        try
        {
            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "INSERT INTO attendance (StudentID, AttendanceDate, Status) VALUES (@StudentID, @Date, @Status)";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@StudentID", ddlStudents.SelectedValue);
                cmd.Parameters.AddWithValue("@Date", txtDate.Text);
                cmd.Parameters.AddWithValue("@Status", ddlStatus.SelectedValue);

                conn.Open();
                cmd.ExecuteNonQuery();
                conn.Close();
            }

            lblMessage.Text = "Attendance recorded successfully!";
            lblMessage.ForeColor = System.Drawing.Color.Green;
            LoadAttendance(); // Refresh table
        }
        catch (Exception ex)
        {
            lblMessage.Text = "Error recording attendance: " + ex.Message;
            lblMessage.ForeColor = System.Drawing.Color.Red;
        }
    }

    // Load attendance records
    private void LoadAttendance()
    {
        try
        {
            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = "SELECT a.AttendanceID, s.Name, a.AttendanceDate, a.Status FROM attendance a JOIN students s ON a.StudentID = s.StudentID ORDER BY a.AttendanceDate DESC";
                SqlDataAdapter da = new SqlDataAdapter(query, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvAttendance.DataSource = dt;
                gvAttendance.DataBind();
            }
        }
        catch (Exception ex)
        {
            lblMessage.Text = "Error loading attendance records: " + ex.Message;
            lblMessage.ForeColor = System.Drawing.Color.Red;
        }
    }
}
