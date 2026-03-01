using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class client_canteen : System.Web.UI.Page
{
    private string connectionString = @"Data Source=.\SQLEXPRESS;AttachDbFilename=E:\College\App_Data\Database.mdf;Integrated Security=True;User Instance=True";

    // Page Load Event
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindGrid();
        }
    }

    // Bind data to GridView
    private void BindGrid()
    {
        using (SqlConnection conn = new SqlConnection(connectionString))
        {
            string query = "SELECT * FROM CanteenTable";
            SqlDataAdapter adapter = new SqlDataAdapter(query, conn);
            DataTable dt = new DataTable();
            adapter.Fill(dt);
            GridViewCanteen.DataSource = dt;
            GridViewCanteen.DataBind();
        }
    }
}
