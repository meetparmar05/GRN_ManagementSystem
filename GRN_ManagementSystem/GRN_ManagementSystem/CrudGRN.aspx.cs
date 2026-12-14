using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;

namespace GRN_ManagementSystem
{
    public partial class CrudGRN : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["cs"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Redirect to login if session expired
                if (Session["UserID"] == null)
                {
                    Response.Redirect("Login.aspx");
                }

                txtGRNDate.Text = DateTime.Now.ToString("yyyy-MM-dd");  // Set current date in yyyy-MM-dd format

                // Bind empty or existing session data to Repeater
                BindItemsRepeater();
            }
        }


        // Create or return item DataTable stored in Session
        private DataTable GetItemDataTable()
        {
            if (Session["ItemData"] == null)
            {
                DataTable dt = new DataTable();
                dt.Columns.Add("ItemName", typeof(string));
                dt.Columns.Add("Quantity", typeof(decimal));
                dt.Columns.Add("Rate", typeof(decimal));
                dt.Columns.Add("Amount", typeof(decimal));
                Session["ItemData"] = dt;
            }
            return (DataTable)Session["ItemData"];
        }


        // Bind items to Repeater and calculate total
        private void BindItemsRepeater()
        {
            DataTable dt = GetItemDataTable();
            rGRNItems.DataSource = dt;
            rGRNItems.DataBind();

            // Recalculate total amount
            decimal total = dt.AsEnumerable().Sum(row => row.Field<decimal>("Amount"));
            if (rGRNItems.Controls.Count > 0)
            {
                Label lblTotal = (Label)rGRNItems.Controls[rGRNItems.Controls.Count - 1].FindControl("lblTotalAmount");
                if (lblTotal != null)
                {
                    lblTotal.Text = total.ToString("0.00");
                }
            }
        }


        // Remove row from Repeater and Session
        protected void rGRNItems_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Remove")
            {
                DataTable dt = GetItemDataTable();
                dt.Rows.RemoveAt(e.Item.ItemIndex);
                Session["ItemData"] = dt;
                BindItemsRepeater();
            }
        }


        // Add new empty row to the Repeater
        protected void btnAddRow_Click(object sender, EventArgs e)
        {
            DataTable dt = GetItemDataTable();
            dt.Rows.Add("", 0, 0, 0);
            Session["ItemData"] = dt;
            BindItemsRepeater();
        }


        // Auto-calculate amount when quantity or rate changes
        protected void CalculateAmount(object sender, EventArgs e)
        {
            DataTable dt = GetItemDataTable();

            TextBox txtChanged = (TextBox)sender;
            RepeaterItem item = (RepeaterItem)txtChanged.NamingContainer;
            int index = item.ItemIndex;

            TextBox txtQuantity = (TextBox)item.FindControl("txtQuantity");
            TextBox txtRate = (TextBox)item.FindControl("txtRate");

            decimal quantity = 0;
            decimal rate = 0;
            decimal amount = 0;

            decimal.TryParse(txtQuantity.Text.Trim(), out quantity);
            decimal.TryParse(txtRate.Text.Trim(), out rate);
            amount = quantity * rate;

            dt.Rows[index]["ItemName"] = ((TextBox)item.FindControl("txtItemName")).Text.Trim();
            dt.Rows[index]["Quantity"] = quantity;
            dt.Rows[index]["Rate"] = rate;
            dt.Rows[index]["Amount"] = amount;

            Session["ItemData"] = dt;
            BindItemsRepeater(); // Refresh UI and totals
        }


        // Save GRN and GRN Items to database using stored procedure
        protected void btnSave_Click(object sender, EventArgs e)
        {
            DataTable dt = GetItemDataTable();
            dt.Rows.Clear(); // Clear session before refilling with current entries

            // Extract item data from UI
            foreach (RepeaterItem item in rGRNItems.Items)
            {
                string itemName = ((TextBox)item.FindControl("txtItemName")).Text.Trim();
                decimal quantity = decimal.Parse(((TextBox)item.FindControl("txtQuantity")).Text.Trim());
                decimal rate = decimal.Parse(((TextBox)item.FindControl("txtRate")).Text.Trim());
                decimal amount = quantity * rate;

                dt.Rows.Add(itemName, quantity, rate, amount);
            }

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                SqlTransaction trans = conn.BeginTransaction();

                try
                {
                    int grnId;

                    // Insert GRN Header
                    SqlCommand cmd = new SqlCommand("sp_InsertGRN", conn, trans);
                    cmd.Parameters.AddWithValue("@Action", "INSERT_GRN_HEADER");
                    cmd.Parameters.AddWithValue("@party_id", Convert.ToInt32(ddlPartyName.SelectedValue));
                    cmd.Parameters.AddWithValue("@ref_no", txtReferenceNumber.Text.Trim());
                    cmd.Parameters.AddWithValue("@ref_date", txtReferenceDate.Text.Trim());
                    cmd.Parameters.AddWithValue("@delivery_address", txtAddress.Text.Trim());
                    cmd.Parameters.AddWithValue("@grn_date", txtGRNDate.Text.Trim());
                    cmd.Parameters.AddWithValue("@remarks", txtRemarks.Text.Trim());
                    cmd.Parameters.AddWithValue("@Createdby", Convert.ToInt32(Session["UserID"]));

                    cmd.CommandType = CommandType.StoredProcedure;

                    // Get GRN ID for item insertion
                    grnId = Convert.ToInt32(cmd.ExecuteScalar());

                    // Insert each GRN Item
                    foreach (DataRow row in dt.Rows)
                    {
                        SqlCommand cmdItem = new SqlCommand("sp_InsertGRN", conn, trans);

                        cmdItem.Parameters.AddWithValue("@Action", "INSERT_GRN_ITEMS");
                        cmdItem.Parameters.AddWithValue("@grn_id", grnId);
                        cmdItem.Parameters.AddWithValue("@item_name", row["ItemName"]);
                        cmdItem.Parameters.AddWithValue("@quantity", row["Quantity"]);
                        cmdItem.Parameters.AddWithValue("@rate", row["Rate"]);

                        cmdItem.CommandType = CommandType.StoredProcedure;

                        cmdItem.ExecuteNonQuery();
                    }

                    // Commit transaction
                    trans.Commit();
                    lblMsg.Text = "GRN saved successfully!";
                    lblMsg.Visible = true;
                    Session["ItemData"] = null;


                    BindItemsRepeater();  // Clear Repeater after save

                    // Clear all input fields
                    ddlPartyName.ClearSelection();
                    txtReferenceNumber.Text = string.Empty;
                    txtReferenceDate.Text = string.Empty;
                    txtAddress.Text = string.Empty;
                    txtGRNDate.Text = string.Empty;
                    txtRemarks.Text = string.Empty;
                }
                catch (Exception ex)
                {
                    // Rollback on error
                    trans.Rollback();
                    lblMsg.Text = "Error: " + ex.Message;
                    lblMsg.Visible = true;
                }
                finally
                {
                    conn.Close();
                }
            }
        }
    }
}