using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace HomeServiceFinder.Pages.New_Admin
{
    public partial class WebForm2 : System.Web.UI.Page
    {
        string conStr = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadAdminProfile();
            }
        }

        private void LoadAdminProfile()
        {
            int userId = Convert.ToInt32(Session["UserID"]);

            using (SqlConnection con = new SqlConnection(conStr))
            {
                SqlCommand cmd = new SqlCommand("Display_User_Details_ByID", con);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@User_ID", userId);

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    txtFullName.Text = dr["User_Name"].ToString();
                    txtEmail.Text = dr["User_EmailID"].ToString();
                    txtPhone.Text = dr["User_ContactNo"].ToString();
                    txtAddress.Text = dr["User_Address"].ToString();
                    ViewState["Password"] = dr["User_Password"].ToString();
                    lblAdminName.Text = dr["User_Name"].ToString();
                }
            }
        }

        protected void btnSaveProfile_Click(object sender, EventArgs e)
        {
            int userId = Convert.ToInt32(Session["UserID"]);
            string passwordToSave = ViewState["Password"].ToString(); // default old password

            using (SqlConnection con = new SqlConnection(conStr))
            {
                SqlCommand cmd = new SqlCommand("Update_User_Details_Admin", con);
                cmd.CommandType = CommandType.StoredProcedure;

                cmd.Parameters.AddWithValue("@User_ID", userId);
                cmd.Parameters.AddWithValue("@User_Name", txtFullName.Text.Trim());
                cmd.Parameters.AddWithValue("@User_EmailID", txtEmail.Text.Trim());
                cmd.Parameters.AddWithValue("@User_ContactNo", txtPhone.Text.Trim());
                cmd.Parameters.AddWithValue("@User_Address", txtAddress.Text.Trim());
                cmd.Parameters.AddWithValue("@City_ID", 1);
                cmd.Parameters.AddWithValue("@State_ID", 1);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            // Show success popup
            ScriptManager.RegisterStartupScript(
                this,
                this.GetType(),
                "updateSuccess",
                "showUpdateSuccess(); setTimeout(function(){ window.location='User.aspx'; }, 1500);",
                true
            );
        }
    }
}