using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class Admin_canteen : System.Web.UI.Page
{
    private string connectionString = @"Data Source=.\SQLEXPRESS;AttachDbFilename=E:\College\App_Data\Database.mdf;Integrated Security=True;User Instance=True";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindGrid();
        }
    }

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

    // RowEditing to enable editing mode
    protected void GridViewCanteen_RowEditing(object sender, GridViewEditEventArgs e)
    {
        GridViewCanteen.EditIndex = e.NewEditIndex;
        BindGrid();
    }

    // Update the record
    protected void GridViewCanteen_RowUpdating(object sender, GridViewUpdateEventArgs e)
    {
        try
        {
            int id = Convert.ToInt32(GridViewCanteen.DataKeys[e.RowIndex].Value);
            TextBox txtDay = (TextBox)GridViewCanteen.Rows[e.RowIndex].FindControl("txtDay");
            TextBox txtFoodName = (TextBox)GridViewCanteen.Rows[e.RowIndex].FindControl("txtFoodName");
            TextBox txtPrice = (TextBox)GridViewCanteen.Rows[e.RowIndex].FindControl("txtPrice");

            string day = txtDay.Text.Trim();
            string foodName = txtFoodName.Text.Trim();
            decimal price;

            if (!decimal.TryParse(txtPrice.Text.Trim(), out price))
            {
                lblMessage.Text = "Error: Invalid price.";
                lblMessage.CssClass = "message error";
                lblMessage.Visible = true;
                return;
            }

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "UPDATE CanteenTable SET Day=@Day, FoodName=@FoodName, Price=@Price WHERE ID=@ID";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@Day", day);
                cmd.Parameters.AddWithValue("@FoodName", foodName);
                cmd.Parameters.AddWithValue("@Price", price);
                cmd.Parameters.AddWithValue("@ID", id);

                conn.Open();
                cmd.ExecuteNonQuery();
            }

            GridViewCanteen.EditIndex = -1;
            BindGrid();
            lblMessage.Text = "Item updated successfully!";
            lblMessage.CssClass = "message success";
            lblMessage.Visible = true;
        }
        catch (Exception ex)
        {
            lblMessage.Text = "Error: " + ex.Message;
            lblMessage.CssClass = "message error";
            lblMessage.Visible = true;
        }
    }

    // Cancel edit operation
    protected void GridViewCanteen_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
    {
        GridViewCanteen.EditIndex = -1;
        BindGrid();
    }

    // Delete the record
    protected void GridViewCanteen_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        try
        {
            int id = Convert.ToInt32(GridViewCanteen.DataKeys[e.RowIndex].Value);

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "DELETE FROM CanteenTable WHERE ID=@ID";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@ID", id);

                conn.Open();
                cmd.ExecuteNonQuery();
            }

            BindGrid();
            lblMessage.Text = "Item deleted successfully!";
            lblMessage.CssClass = "message success";
            lblMessage.Visible = true;
        }
        catch (Exception ex)
        {
            lblMessage.Text = "Error: " + ex.Message;
            lblMessage.CssClass = "message error";
            lblMessage.Visible = true;
        }
    }

    // Add new item
    protected void btnAddNew_Click(object sender, EventArgs e)
    {
        try
        {
            string day = txtDay.Text.Trim();
            string foodName = txtFoodName.Text.Trim();
            string priceText = txtPrice.Text.Trim();

            if (string.IsNullOrEmpty(day) || string.IsNullOrEmpty(foodName) || string.IsNullOrEmpty(priceText))
            {
                lblMessage.Text = "Please fill in all fields.";
                lblMessage.CssClass = "message error";
                lblMessage.Visible = true;
                return;
            }

            decimal price;
            if (!decimal.TryParse(priceText, out price))
            {
                lblMessage.Text = "Please enter a valid price.";
                lblMessage.CssClass = "message error";
                lblMessage.Visible = true;
                return;
            }

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "INSERT INTO CanteenTable (Day, FoodName, Price) VALUES (@Day, @FoodName, @Price)";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@Day", day);
                cmd.Parameters.AddWithValue("@FoodName", foodName);
                cmd.Parameters.AddWithValue("@Price", price);

                conn.Open();
                cmd.ExecuteNonQuery();
            }

            BindGrid();
            txtDay.Text = string.Empty;
            txtFoodName.Text = string.Empty;
            txtPrice.Text = string.Empty;
            lblMessage.Text = "Item added successfully!";
            lblMessage.CssClass = "message success";
            lblMessage.Visible = true;
        }
        catch (Exception ex)
        {
            lblMessage.Text = "Error: " + ex.Message;
            lblMessage.CssClass = "message error";
            lblMessage.Visible = true;
        }
    }
}
