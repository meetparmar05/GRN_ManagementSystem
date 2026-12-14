using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GRN_ManagementSystem
{
    public partial class Dashboard : System.Web.UI.Page
    {
        private string connectionString = ConfigurationManager.ConnectionStrings["cs"].ToString();
        protected void Page_Load(object sender, EventArgs e)
        {
            // Check if Admin ID is available in session
            if (Session["UserID"] == null)
            {
                Response.Redirect("Login.aspx"); // Redirect to login if session is missing
            }


            if (!IsPostBack)
            {
                FetchCounts();
            }

        }
            /// <summary>
            /// Fetches counts for Users, Categories, Boats, Bookings (Pending, Confirmed, Cancelled), and Feedbacks from the database
            /// and binds them to the respective literal controls.
            /// </summary>
            private void FetchCounts()
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    try
                    {
                        // Open the database connection
                        conn.Open();

                        // Fetch the Users count
                        SqlCommand cmdUsers = new SqlCommand("SELECT COUNT(*) FROM Users", conn);
                        litUserCount.Text = cmdUsers.ExecuteScalar().ToString();

                        // Fetch the Categories count
                        SqlCommand cmdCategories = new SqlCommand("SELECT COUNT(*) FROM Parties", conn);
                        litPartiesCount.Text = cmdCategories.ExecuteScalar().ToString();

                        // Fetch the Boats count
                        SqlCommand cmdBoats = new SqlCommand("SELECT COUNT(*) FROM GRNMaster", conn);
                        litGRNCount.Text = cmdBoats.ExecuteScalar().ToString();
                    }
                    catch (Exception ex)
                    {
                        // Handle any database connection or execution errors
                        // Log error (e.g., log to a file or show a friendly error message)
                        Response.Write($"<script>alert('Error: {ex.Message}');</script>");
                    }
                }
            }
        }
    }