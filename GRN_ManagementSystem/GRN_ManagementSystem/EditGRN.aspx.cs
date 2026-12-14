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
    public partial class EditGRN : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["cs"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["grn_id"] != null && Session["UserID"] != null)
                {
                    int grnId = Convert.ToInt32(Request.QueryString["grn_id"]);
                    LoadGRNData(grnId);
                }
                else
                {
                    Response.Redirect("ViewGRN.aspx");
                }
                    BindItemsRepeater(); // New entry
            }
        }


        

        private void LoadGRNData(int grnId)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();

                // Load GRN Master
                SqlCommand cmd = new SqlCommand("SELECT * FROM GRNMaster WHERE GRNID = @GRNID", conn);
                cmd.Parameters.AddWithValue("@GRNID", grnId);
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    lblGRNCreatedDate.Text = dr["CreatedDate"].ToString();
                    ddlPartyName.SelectedValue = dr["PartyID"].ToString();
                    txtReferenceNumber.Text = dr["ReferenceNumber"].ToString();
                    txtReferenceDate.Text = Convert.ToDateTime(dr["ReferenceDate"]).ToString("yyyy-MM-dd");
                    txtAddress.Text = dr["Address"].ToString();
                    txtGRNDate.Text = Convert.ToDateTime(dr["GRNDate"]).ToString("yyyy-MM-dd");
                    txtRemarks.Text = dr["Remarks"].ToString();
                }
                else
                {
                    // GRNID not found, redirect to view page
                    Response.Redirect("ViewGRN.aspx");
                    return;
                }
                dr.Close();

                // Load GRN Items
                SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM GRNItems WHERE GRNID = @GRNID", conn);
                da.SelectCommand.Parameters.AddWithValue("@GRNID", grnId);
                DataTable dt = new DataTable();
                da.Fill(dt);
                Session["ItemData"] = dt;

                BindItemsRepeater();
            }
        }

        private DataTable GetItemDataTable()
        {

            // If ItemData already exists in session, clone only the necessary columns
            if (Session["ItemData"] != null)
            {
                DataTable original = (DataTable)Session["ItemData"];
                DataTable cleaned = new DataTable();

                cleaned.Columns.Add("ItemName", typeof(string));
                cleaned.Columns.Add("Quantity", typeof(decimal));
                cleaned.Columns.Add("Rate", typeof(decimal));
                cleaned.Columns.Add("Amount", typeof(decimal));

                foreach (DataRow row in original.Rows)
                {
                    cleaned.Rows.Add(
                        row["ItemName"],
                        row["Quantity"],
                        row["Rate"],
                        row["Amount"]
                    );
                }

                Session["ItemData"] = cleaned;
                return cleaned;
            }
            else
            {
                // If no session data, create fresh table
                DataTable dt = new DataTable();
                dt.Columns.Add("ItemName", typeof(string));
                dt.Columns.Add("Quantity", typeof(decimal));
                dt.Columns.Add("Rate", typeof(decimal));
                dt.Columns.Add("Amount", typeof(decimal));
                Session["ItemData"] = dt;
                return dt;
            }
        }

        private void BindItemsRepeater()
        {
            rGRNItems.DataSource = GetItemDataTable();
            rGRNItems.DataBind();
        }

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
            // Get the DataTable of item data
            DataTable dt = GetItemDataTable();

            // Get the changed textbox control (either Quantity or Rate)
            TextBox txtChanged = (TextBox)sender;
            RepeaterItem item = (RepeaterItem)txtChanged.NamingContainer;
            int index = item.ItemIndex;  // Get the index of the item being updated

            // Find the quantity and rate controls in the repeater item
            TextBox txtQuantity = (TextBox)item.FindControl("txtQuantity");
            TextBox txtRate = (TextBox)item.FindControl("txtRate");

            // Declare the variables for quantity, rate, and amount
            decimal quantity = 0;
            decimal rate = 0;
            decimal amount = 0;

            // Parse the quantity and rate from the textboxes
            decimal.TryParse(txtQuantity.Text.Trim(), out quantity);
            decimal.TryParse(txtRate.Text.Trim(), out rate);

            // Calculate the amount
            amount = quantity * rate;

            // Update the values in the DataTable
            dt.Rows[index]["ItemName"] = ((TextBox)item.FindControl("txtItemName")).Text.Trim();
            dt.Rows[index]["Quantity"] = quantity;
            dt.Rows[index]["Rate"] = rate;
            dt.Rows[index]["Amount"] = amount;

            // Save the updated DataTable back to the session
            Session["ItemData"] = dt;

            // Refresh the Repeater to reflect the updated values
            BindItemsRepeater(); // Refresh UI with updated amounts
        }


        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            DataTable dt = GetItemDataTable();
            dt.Rows.Clear();

            foreach (RepeaterItem item in rGRNItems.Items)
            {
                string itemName = ((TextBox)item.FindControl("txtItemName")).Text.Trim();
                decimal quantity = decimal.Parse(((TextBox)item.FindControl("txtQuantity")).Text.Trim());
                decimal rate = decimal.Parse(((TextBox)item.FindControl("txtRate")).Text.Trim());
                

                dt.Rows.Add(itemName, quantity, rate);
            }

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                SqlTransaction trans = conn.BeginTransaction();

                try
                {
                    int grnId = 0;
                    bool isEdit = Request.QueryString["grn_id"] != null;

                    SqlCommand cmd;
                    if (isEdit)
                    {
                        grnId = Convert.ToInt32(Request.QueryString["grn_id"]);
                        cmd = new SqlCommand("sp_GRNOperations", conn, trans)
                        {
                            CommandType = CommandType.StoredProcedure
                        };
                        cmd.Parameters.AddWithValue("@Action", "UPDATE_GRN_MASTER");
                        cmd.Parameters.AddWithValue("@GRNID", grnId);
                    }
                    else
                    {
                        cmd = new SqlCommand("sp_GRNOperations", conn, trans)
                        {
                            CommandType = CommandType.StoredProcedure
                        };
                        SqlParameter outParam = new SqlParameter("@grn_id", SqlDbType.Int)
                        {
                            Direction = ParameterDirection.Output
                        };
                        cmd.Parameters.AddWithValue("@Action", "INSERT_GRN_MASTER");
                        cmd.Parameters.Add(outParam);
                    }

                    cmd.Parameters.AddWithValue("@PartyID", Convert.ToInt32(ddlPartyName.SelectedValue));
                    cmd.Parameters.AddWithValue("@ReferenceNumber", txtReferenceNumber.Text.Trim());
                    cmd.Parameters.AddWithValue("@ReferenceDate", txtReferenceDate.Text.Trim());
                    cmd.Parameters.AddWithValue("@Address", txtAddress.Text.Trim());
                    cmd.Parameters.AddWithValue("@GRNDate", txtGRNDate.Text.Trim());
                    cmd.Parameters.AddWithValue("@Remarks", txtRemarks.Text.Trim());
                    cmd.Parameters.AddWithValue("@CreatedBy", 1);

                    cmd.ExecuteNonQuery();

                    if (!isEdit)
                    {
                        grnId = Convert.ToInt32(cmd.Parameters["@grn_id"].Value);
                    }
                    else
                    {
                        // Delete old items for update
                        SqlCommand delCmd = new SqlCommand("DELETE FROM GRNItems WHERE GRNID = @GRNID", conn, trans);
                        delCmd.Parameters.AddWithValue("@GRNID", grnId);
                        delCmd.ExecuteNonQuery();
                    }

                    // Insert Items
                    foreach (DataRow row in dt.Rows)
                    {
                        SqlCommand cmdItem = new SqlCommand("sp_GRNOperations", conn, trans)
                        {
                            CommandType = CommandType.StoredProcedure
                        };
                        cmdItem.Parameters.AddWithValue("@Action", "INSERT_GRN_ITEM");
                        cmdItem.Parameters.AddWithValue("@GRNID", grnId);
                        cmdItem.Parameters.AddWithValue("@item_name", row["ItemName"]);
                        cmdItem.Parameters.AddWithValue("@quantity", row["Quantity"]);
                        cmdItem.Parameters.AddWithValue("@rate", row["Rate"]);
                        
                        cmdItem.ExecuteNonQuery();
                    }

                    trans.Commit();
                    lblMsg.Text = "GRN saved successfully!";
                    Session["ItemData"] = null;
                    BindItemsRepeater();
                }
                catch (Exception ex)
                {
                    trans.Rollback();
                    lblMsg.Text = "Error: " + ex.Message;
                }
            }
        }

    }
}