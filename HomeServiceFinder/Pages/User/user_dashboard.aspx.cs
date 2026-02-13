using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Linq;

namespace HomeServiceFinder.Pages.User
{
    public partial class user_dashboard : System.Web.UI.Page
    {
        public string constr = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;
        public SqlDataAdapter sda;
        public SqlCommand cmd;
        public DataSet sd;
        protected void Page_Load(object sender, EventArgs e)
        {
            // 1. Tell the browser NOT to cache this page
            Response.Cache.SetCacheability(HttpCacheability.NoCache);
            Response.Cache.SetNoStore();
            Response.Cache.SetExpires(DateTime.UtcNow.AddHours(-1));
            Response.Cache.SetRevalidation(HttpCacheRevalidation.AllCaches);

            // 2. Check if user is logged in
            bool isLoggedIn = Session["UserID"] != null;

            // 3. Update UI - This is why it works as a landing page
            // Guests see "Sign In", Logged-in users see "Profile" and "Logout"
            profile.Visible = isLoggedIn;
            btnLogout.Visible = isLoggedIn;
            signin.Visible = !isLoggedIn;

            if (!IsPostBack)
            {
                LoadService();
            }
        }


        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Session.RemoveAll();

            // Clear Authentication Cookies if you are using FormsAuthentication
            // System.Web.Security.FormsAuthentication.SignOut();

            Response.Cache.SetCacheability(HttpCacheability.NoCache);
            Response.Cache.SetNoStore();

            // Redirect to login
            Response.Redirect("~/Pages/login_signup/loginPage.aspx", true);
        }


        private void LoadService()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(constr))
                using (SqlCommand cmd = new SqlCommand("View_ServiceMasterTop3", con))
                {
                    cmd.CommandType = CommandType.StoredProcedure;

                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    if (dt.Rows.Count > 0)
                    {
                        rptWorkers.DataSource = dt;
                        rptWorkers.DataBind();
                    }
                    else
                    {
                        lblMessage.Text = "No services found.";
                    }
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error: " + ex.Message;
            }
        }

        protected void btnProfile_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Pages/User/Profile.aspx");
        }

        protected void btnSignup_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Pages/login_signup/User_SignUp.aspx");
        }

        protected void btnMoreService_Click(object sender, EventArgs e)
        {
            Response.Redirect("service.aspx");
        }
    }
}