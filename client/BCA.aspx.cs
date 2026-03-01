using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

public partial class client_BCA : System.Web.UI.Page
{
    protected string connString = @"Data Source=.\SQLEXPRESS;AttachDbFilename=E:\College\App_Data\Database.mdf;Integrated Security=True;User Instance=True";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindBCAData();
        }
    }

    // Bind the BCA data (course details) using a SELECT query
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
}
