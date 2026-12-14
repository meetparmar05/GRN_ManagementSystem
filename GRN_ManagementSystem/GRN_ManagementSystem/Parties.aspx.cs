using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GRN_ManagementSystem
{
    public partial class Parties : System.Web.UI.Page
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
                // Check if user is logged in
                if (Session["UserID"] == null)
                {
                    Response.Redirect("Login.aspx");
                }

                getParties();

                lblMsg.Visible = false;
            }
        }


        // Method to get all parties and bind them to the Repeater
        private void getParties()
        {
            con = new SqlConnection(conStr);
            cmd = new SqlCommand("sp_Parties", con);

            cmd.Parameters.AddWithValue("@Action", "SELECT");
            cmd.CommandType = CommandType.StoredProcedure;
            sda = new SqlDataAdapter(cmd);
            dt = new DataTable();
            sda.Fill(dt);
            rParties.DataSource = dt;
            rParties.DataBind();

        }


        // Event handler for Repeater item commands (edit)
        protected void rParties_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "edit")
            {
                using (con = new SqlConnection(conStr))
                {
                    cmd = new SqlCommand("sp_Parties", con);

                    cmd.Parameters.AddWithValue("@Action", "GETBYID");
                    cmd.Parameters.AddWithValue("@PartyID", e.CommandArgument);
                    cmd.CommandType = CommandType.StoredProcedure;
                    sda = new SqlDataAdapter(cmd);
                    dt = new DataTable();
                    sda.Fill(dt);

                    // Populate fields with existing values
                    txtPartiesName.Text = dt.Rows[0]["PartyName"].ToString();
                    hdnId.Value = dt.Rows[0]["PartyID"].ToString();
                    txtPartiesAddress.Text = dt.Rows[0]["PartyAddress"].ToString();

                    btnAddOrUpdate.Text = "Update";
                }
            }
        }


        // Add or update party when button is clicked
        protected void btnAddOrUpdate_Click(object sender, EventArgs e)
        {
            int hdnUserId = Convert.ToInt32(hdnId.Value);

            using (con = new SqlConnection(conStr))
            {
                cmd = new SqlCommand("sp_Parties", con);

                // Decide action based on whether it's a new or existing record
                cmd.Parameters.AddWithValue("@Action", hdnUserId == 0 ? "INSERT" : "UPDATE");
                cmd.Parameters.AddWithValue("@PartyName", txtPartiesName.Text.Trim());
                cmd.Parameters.AddWithValue("@PartyID", hdnUserId);
                cmd.Parameters.AddWithValue("@PartyAddress", txtPartiesAddress.Text.Trim());

                cmd.CommandType = CommandType.StoredProcedure;
                try
                {
                    con.Open();
                    cmd.ExecuteNonQuery();

                    string action = hdnUserId == 0 ? "Inserted" : "Updated";
                    lblMsg.Text = "Party " + action + " Successfully";
                    lblMsg.CssClass = "alert alert-success";
                    lblMsg.Visible = true;
                    clearInputs();
                    getParties();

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

        // Clear form inputs when clear button is clicked
        protected void btnClear_Click(object sender, EventArgs e)
        {
            clearInputs();
        }

        // Clear all input fields and reset form
        private void clearInputs()
        {
            txtPartiesName.Text = string.Empty;
            txtPartiesAddress.Text = string.Empty;
            hdnId.Value = "0";
            btnAddOrUpdate.Text = "Add";
        }
    }
}