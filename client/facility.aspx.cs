using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class client_facility : System.Web.UI.Page
{
    // Connection string to the database
    private string connectionString = (@"Data Source=.\SQLEXPRESS;AttachDbFilename=E:\College\App_Data\Database.mdf;Integrated Security=True;User Instance=True");

    // This variable stores the current sort expression and direction
    private string sortDirection = "ASC";
    private string sortExpression = "Facility";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // Bind the GridView when the page is first loaded
            BindGrid();
        }
    }

    // Method to bind data to GridView
    private void BindGrid()
    {
        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            // SQL query to fetch records where Availability = 1 (True) and apply sorting
            string query = "SELECT * FROM FacilityTable WHERE Availability = 1 ORDER BY " + sortExpression + " " + sortDirection;

            SqlDataAdapter adapter = new SqlDataAdapter(query, conn);
            DataTable dt = new DataTable();
            adapter.Fill(dt);

            // Bind the data to GridView
            GridViewFacility.DataSource = dt;
            GridViewFacility.DataBind();
        }
    }

    // Handle the RowDataBound event to customize the appearance of rows based on data
    protected void GridViewFacility_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            // Check the value in the Availability column (assuming it's the 3rd column - index 2)
            if (e.Row.Cells[2].Text == "True")
            {
                e.Row.BackColor = System.Drawing.Color.LightGreen; // Available facility
            }
            else
            {
                e.Row.BackColor = System.Drawing.Color.LightGray; // Unavailable facility
            }
        }
    }

    // Handle sorting when the column header is clicked
    protected void GridViewFacility_Sorting(object sender, GridViewSortEventArgs e)
    {
        // Determine the new sort direction
        if (sortExpression == e.SortExpression)
        {
            // If the same column is clicked, toggle the direction
            sortDirection = (sortDirection == "ASC") ? "DESC" : "ASC";
        }
        else
        {
            // If a different column is clicked, set the new column and default to ascending
            sortExpression = e.SortExpression;
            sortDirection = "ASC";
        }

        // Rebind the grid with sorted data
        BindGrid();
    }
}
