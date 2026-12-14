using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GRN_ManagementSystem
{
    public partial class GRN : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
           
        }

        protected void lbLogout_Click(object sender, EventArgs e)
        {
            Session.Remove("UserID");
            Session.Remove("UserName");
            Session.Remove("AuthRole");

            // Destroy the entire session for the current user
            Session.Abandon();

            // Redirect to the login page
            Response.Redirect("Login.aspx");
        }
    }
}