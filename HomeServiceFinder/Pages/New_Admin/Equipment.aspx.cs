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
    public partial class Equipment : System.Web.UI.Page
    {
        string connString = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadServices();
            }
        }

        private void LoadServices()
        {
            using (SqlConnection con = new SqlConnection(connString))
            {
                SqlCommand cmd = new SqlCommand("View_ServiceMaster", con);
                cmd.CommandType = CommandType.StoredProcedure;

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                ddlService.DataSource = dt;
                ddlService.DataTextField = "Service_Name";
                ddlService.DataValueField = "Service_ID";
                ddlService.DataBind();
            }

            ddlService.Items.Insert(0, new ListItem("-- Select Service --", ""));
        }
        protected void btnAddEquipment_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(connString))
            {
                SqlCommand cmd = new SqlCommand("Insert_Equipment", con);
                cmd.CommandType = System.Data.CommandType.StoredProcedure;

                cmd.Parameters.AddWithValue("@Equipment_Name", txtEquipmentName.Text);
                cmd.Parameters.AddWithValue("@Service_ID", ddlService.SelectedValue);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            lblMsg.Text = "Equipment added successfully!";
            lblMsg.ForeColor = System.Drawing.Color.Green;

            txtEquipmentName.Text = "";

        }
    }
}