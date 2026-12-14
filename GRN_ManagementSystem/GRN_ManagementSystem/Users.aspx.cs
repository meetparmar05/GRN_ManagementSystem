using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace GRN_ManagementSystem
{
    public partial class Users : System.Web.UI.Page
    {
        public string conStr = ConfigurationManager.ConnectionStrings["cs"].ConnectionString;

        SqlConnection con;
        SqlCommand cmd;
        SqlDataAdapter sda;
        DataTable dt;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Check user authentication
                if (Session["AuthRole"] == null)
                {
                    Response.Redirect("Login.aspx");
                }

                // Only Admins can access this page
                if (Session["AuthRole"].ToString() != "Admin")
                {
                    Response.Redirect("Dashboard.aspx");
                }
                else
                {
                    getUsers();
                }
                lblMsg.Visible = false;
            }
        }


        // Method to fetch users from DB and bind to Repeater
        private void getUsers()
        {
            con = new SqlConnection(conStr);
            cmd = new SqlCommand("sp_Users", con);

            cmd.Parameters.AddWithValue("@Action", "SELECT");
            cmd.CommandType = CommandType.StoredProcedure;
            sda = new SqlDataAdapter(cmd);
            dt = new DataTable();
            sda.Fill(dt);
            rUsers.DataSource = dt;
            rUsers.DataBind();

        }


        // Repeater item command event to handle edit
        protected void rUsers_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "edit")
            {
                // Fetch user by ID and populate fields for editing
                using (con = new SqlConnection(conStr))
                {
                    cmd = new SqlCommand("sp_Users", con);

                    cmd.Parameters.AddWithValue("@Action", "GETBYID");
                    cmd.Parameters.AddWithValue("@UserID", e.CommandArgument);
                    cmd.CommandType = CommandType.StoredProcedure;
                    sda = new SqlDataAdapter(cmd);
                    dt = new DataTable();
                    sda.Fill(dt);

                    txtName.Text = dt.Rows[0]["UserName"].ToString();
                    hdnId.Value = dt.Rows[0]["UserId"].ToString();
                    txtPassword.Text = dt.Rows[0]["AuthPassword"].ToString();
                    ddlUserRole.SelectedValue = dt.Rows[0]["AuthRole"].ToString();

                    btnAddOrUpdate.Text = "Update";
                }
            }
        }


        // Button click event to insert or update user
        protected void btnAddOrUpdate_Click(object sender, EventArgs e)
        {
            int hdnUserId = Convert.ToInt32(hdnId.Value);

            using (con = new SqlConnection(conStr))
            {
                cmd = new SqlCommand("sp_Users", con);

                // Set INSERT or UPDATE action based on hidden ID
                cmd.Parameters.AddWithValue("@Action", hdnUserId == 0 ? "INSERT" : "UPDATE");
                cmd.Parameters.AddWithValue("@UserName", txtName.Text.Trim());
                cmd.Parameters.AddWithValue("@UserId", hdnUserId);
                cmd.Parameters.AddWithValue("@AuthPassword", txtPassword.Text.Trim());
                cmd.Parameters.AddWithValue("@AuthRole", ddlUserRole.SelectedValue);

                cmd.CommandType = CommandType.StoredProcedure;
                try
                {
                    con.Open();
                    cmd.ExecuteNonQuery();

                    string action = hdnUserId == 0 ? "Inserted" : "Updated";
                    lblMsg.Text = "User " + action + " Successfully";
                    lblMsg.CssClass = "alert alert-success";
                    lblMsg.Visible = true;
                    clearInputs();
                    getUsers();

                }
                catch (Exception ex)
                {
                    lblMsg.Text = ex.Message;
                    lblMsg.CssClass = "alert alert-danger";
                    lblMsg.Visible = true;
                }
                finally
                {
                    con.Close();
                }
            }
        }


        // Clear button event handler
        protected void btnClear_Click(object sender, EventArgs e)
        {
            clearInputs();
        }

        // Method to reset form inputs
        private void clearInputs()
        {
            txtName.Text = string.Empty;
            txtPassword.Text = string.Empty;
            hdnId.Value = "0";
            ddlUserRole.ClearSelection();
            btnAddOrUpdate.Text = "Add";
        }
    }
}