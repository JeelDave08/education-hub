using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class Admin_facility : System.Web.UI.Page
{
    // Connection string to the database
    private string connectionString = @"Data Source=.\SQLEXPRESS;AttachDbFilename=E:\College\App_Data\Database.mdf;Integrated Security=True;User Instance=True";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // Bind the GridView when the page is loaded
            BindGrid();
        }
    }

    // Method to bind data to GridView
    private void BindGrid()
    {
        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            string query = "SELECT * FROM FacilityTable"; // Replace with your actual table name
            SqlDataAdapter adapter = new SqlDataAdapter(query, conn);
            DataTable dt = new DataTable();
            adapter.Fill(dt);
            GridViewCanteen.DataSource = dt;
            GridViewCanteen.DataBind();
        }
    }

    // Handle the RowEditing event to edit facility details
    protected void GridViewCanteen_RowEditing(object sender, GridViewEditEventArgs e)
    {
        GridViewCanteen.EditIndex = e.NewEditIndex;
        BindGrid(); // Refresh the GridView to show the row in edit mode
    }

    // Handle the RowUpdating event to save edited facility details to the database
    protected void GridViewCanteen_RowUpdating(object sender, GridViewUpdateEventArgs e)
    {
        try
        {
            int id = Convert.ToInt32(GridViewCanteen.DataKeys[e.RowIndex].Value);

            // Retrieve values from the GridView controls
            TextBox txtFacility = (TextBox)GridViewCanteen.Rows[e.RowIndex].FindControl("txtFacility");
            TextBox txtLocation = (TextBox)GridViewCanteen.Rows[e.RowIndex].FindControl("txtLocation");
            DropDownList ddlAvailability = (DropDownList)GridViewCanteen.Rows[e.RowIndex].FindControl("ddlAvailability");

            string facility = txtFacility.Text.Trim();
            string location = txtLocation.Text.Trim();
            bool availability = ddlAvailability.SelectedValue == "1";

            // Update the database with new values
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "UPDATE FacilityTable SET Facility=@Facility, Location=@Location, Availability=@Availability WHERE ID=@ID";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@Facility", facility);
                cmd.Parameters.AddWithValue("@Location", location);
                cmd.Parameters.AddWithValue("@Availability", availability);
                cmd.Parameters.AddWithValue("@ID", id);

                conn.Open();
                cmd.ExecuteNonQuery();
                conn.Close();
            }

            GridViewCanteen.EditIndex = -1; // Reset editing mode
            BindGrid(); // Refresh the grid after the update
        }
        catch (Exception ex)
        {
            lblMessage.Text = "Error: " + ex.Message;
            lblMessage.CssClass = "message error";
            lblMessage.Visible = true;
        }
    }

    // Handle the RowCancelingEdit event to cancel the edit operation
    protected void GridViewCanteen_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
    {
        GridViewCanteen.EditIndex = -1; // Cancel the editing mode
        BindGrid(); // Refresh the grid
    }

    // Handle the RowDeleting event to delete a facility
    protected void GridViewCanteen_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        try
        {
            int id = Convert.ToInt32(GridViewCanteen.DataKeys[e.RowIndex].Value);

            // Delete the record from the database
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "DELETE FROM FacilityTable WHERE ID=@ID";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@ID", id);

                conn.Open();
                cmd.ExecuteNonQuery();
                conn.Close();
            }

            BindGrid(); // Refresh the grid after deletion
        }
        catch (Exception ex)
        {
            lblMessage.Text = "Error: " + ex.Message;
            lblMessage.CssClass = "message error";
            lblMessage.Visible = true;
        }
    }

    // Method to handle adding new facility
    protected void btnAddNew_Click(object sender, EventArgs e)
    {
        try
        {
            string facility = txtFacility.Text.Trim();
            string location = txtLocation.Text.Trim();
            bool availability = ddlAvailability.SelectedValue == "1";

            // Insert the new record into the database
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "INSERT INTO FacilityTable (Facility, Location, Availability) VALUES (@Facility, @Location, @Availability)";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@Facility", facility);
                cmd.Parameters.AddWithValue("@Location", location);
                cmd.Parameters.AddWithValue("@Availability", availability);

                conn.Open();
                cmd.ExecuteNonQuery();
                conn.Close();
            }

            // Clear inputs and refresh GridView
            txtFacility.Text = "";
            txtLocation.Text = "";
            BindGrid();
        }
        catch (Exception ex)
        {
            lblMessage.Text = "Error: " + ex.Message;
            lblMessage.CssClass = "message error";
            lblMessage.Visible = true;
        }
    }
}
