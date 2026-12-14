using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;


namespace GRN_ManagementSystem
{
    public partial class ViewGRN : System.Web.UI.Page
    {
        string conStr = ConfigurationManager.ConnectionStrings["cs"].ConnectionString;
        SqlConnection con;
        SqlCommand cmd;
        SqlDataAdapter sda;
        DataTable dt;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("Login.aspx");
            }
            else
            {
                getGRNList();
            }
        }


        // Method to fetch and bind the list of GRNs
        private void getGRNList()
        {
            con = new SqlConnection(conStr);
            cmd = new SqlCommand("sp_GRNList", con);

            cmd.Parameters.AddWithValue("@Action", "SELECT");
            cmd.CommandType = CommandType.StoredProcedure;
            sda = new SqlDataAdapter(cmd);
            dt = new DataTable();
            sda.Fill(dt);
            rGRNList.DataSource = dt;
            rGRNList.DataBind();

        }


        // Repeater command event to handle "View" button click
        protected void rGRNList_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "view")
            {
                // Redirect to GRNDetails page with GRN ID in query string
                string grnId = e.CommandArgument.ToString();
                Response.Redirect("GRNDetails.aspx?GRNID=" + grnId);
            }

            if (e.CommandName == "Edit")
            {
                // Redirect to GRNDetails page with GRN ID in query string
                string grnId = e.CommandArgument.ToString();
                Response.Redirect("EditGRN.aspx?grn_id=" + grnId);
            }
        }
    }
}