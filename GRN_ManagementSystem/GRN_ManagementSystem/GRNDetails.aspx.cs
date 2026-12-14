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
    public partial class GRNDetails : System.Web.UI.Page
    {
        string constr = ConfigurationManager.ConnectionStrings["cs"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Check if GRNID is present in query string and user is logged in
                if (Request.QueryString["GRNID"] != null && Session["UserID"] != null)
                {
                    int grnId = Convert.ToInt32(Request.QueryString["GRNID"]);
                    LoadGRNDetails(grnId);  // Load GRN details from database
                }
                else
                {
                    Response.Redirect("ViewGRN.aspx");
                }
            }
        }


        // Method to load GRN header and item details based on GRNID
        private void LoadGRNDetails(int grnId)
        {
            using (SqlConnection con = new SqlConnection(constr))
            {
                using (SqlCommand cmd = new SqlCommand("sp_GetFullGRNDetailsByID", con))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@GRNID", grnId);
                    con.Open();

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        // Read GRN Header (first result set)
                        if (reader.Read())
                        {
                            lblGRNID.Text = reader["GRNID"].ToString();
                            lblGRNDate.Text = Convert.ToDateTime(reader["GRNDate"]).ToString("dd-MM-yyyy");
                            lblPartyName.Text = reader["PartyName"].ToString();
                            lblReferenceNumber.Text = reader["ReferenceNumber"].ToString();
                            lblReferenceDate.Text = Convert.ToDateTime(reader["ReferenceDate"]).ToString("dd-MM-yyyy");
                            lblAddress.Text = reader["Address"].ToString();
                            lblRemarks.Text = reader["Remarks"].ToString();
                            lblCreatedby.Text = reader["UserName"].ToString();
                            lblGRNCreatedUserRole.Text = reader["AuthRole"].ToString();
                            lblGRNCreatedDate.Text = reader["CreatedDate"].ToString();
                        }
                        else
                        {
                            // GRNID not found, redirect to view page
                            Response.Redirect("ViewGRN.aspx");
                            return;
                        }

                        // Move to the next result set: GRN items
                        if (reader.NextResult())
                        {
                            DataTable dt = new DataTable();
                            dt.Load(reader);
                            rGRNItemsList.DataSource = dt;
                            rGRNItemsList.DataBind();
                        }
                    }
                }
            }
        }

    }
}