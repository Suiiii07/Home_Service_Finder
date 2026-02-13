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
    public partial class Services : System.Web.UI.Page
    {
        string connString = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CountService();
                LoadServiceData();
            }
        }

        void LoadServiceData()
        {
            using (SqlConnection con = new SqlConnection(connString))
            {
                SqlDataAdapter da = new SqlDataAdapter("View_ServiceMaster", con);
                da.SelectCommand.CommandType = CommandType.StoredProcedure;

                DataTable dt = new DataTable();
                da.Fill(dt);

                UserGrid.DataSource = dt;
                UserGrid.DataBind();
            }
        }

        protected void CountService()
        {
            using (SqlConnection con = new SqlConnection(connString))
            {
                SqlCommand cmd = new SqlCommand("Count_Service", con);
                cmd.CommandType = CommandType.StoredProcedure;
                con.Open();
                lblTotalProviders.Text = cmd.ExecuteScalar().ToString();
            }
        }

        protected void UserGrid_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            UserGrid.PageIndex = e.NewPageIndex;
            LoadServiceData();
        }

        protected void UserGrid_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditService")
            {
                LoadService(id);
                ScriptManager.RegisterStartupScript(this, GetType(), "m", "openModal();", true);
            }

            if (e.CommandName == "ViewEquipment")
            {
                LoadEquipment(id);
                ScriptManager.RegisterStartupScript(this, GetType(), "e", "openEquipmentModal();", true);
            }
        }

        void LoadService(int serviceId)
        {
            using (SqlConnection con = new SqlConnection(connString))
            {
                SqlCommand cmd = new SqlCommand(
                    "SELECT * FROM ServiceMaster WHERE Service_ID=@ID", con);

                cmd.Parameters.AddWithValue("@ID", serviceId);
                con.Open();

                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    hfServiceID.Value = serviceId.ToString();
                    txtServiceName.Text = dr["Service_Name"].ToString();
                }
            }
        }

        void LoadEquipment(int serviceId)
        {
            using (SqlConnection con = new SqlConnection(connString))
            {
                SqlDataAdapter da = new SqlDataAdapter("View_Equipment_ByID", con);
                da.SelectCommand.CommandType = CommandType.StoredProcedure;
                da.SelectCommand.Parameters.AddWithValue("@Service_ID", serviceId);

                DataTable dt = new DataTable();
                da.Fill(dt);

                gvEquipment.DataSource = dt;
                gvEquipment.DataBind();
            }
        }

        protected void btnUpdateService_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(connString))
            {
                SqlCommand cmd = new SqlCommand(
                    "UPDATE ServiceMaster SET Service_Name=@Name WHERE Service_ID=@ID", con);

                cmd.Parameters.AddWithValue("@ID", hfServiceID.Value);
                cmd.Parameters.AddWithValue("@Name", txtServiceName.Text.Trim());

                con.Open();
                cmd.ExecuteNonQuery();
            }

            LoadServiceData();
            ScriptManager.RegisterStartupScript(this, GetType(), "x", "closeModal();", true);
        }

        protected void gvEquipment_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "EditEquipment")
            {
                int eqId = Convert.ToInt32(e.CommandArgument);

                using (SqlConnection con = new SqlConnection(connString))
                {
                    SqlCommand cmd = new SqlCommand(
                        "SELECT * FROM EquipmentMaster WHERE Equipment_ID=@ID", con);

                    cmd.Parameters.AddWithValue("@ID", eqId);
                    con.Open();

                    SqlDataReader dr = cmd.ExecuteReader();
                    if (dr.Read())
                    {
                        hfEquipID.Value = eqId.ToString();
                        txtEquipmentName.Text = dr["Equipment_Name"].ToString();
                    }
                }

                ScriptManager.RegisterStartupScript(this, GetType(), "y", "openEquipmentModal();", true);
            }
        }

        protected void btnUpdateEquipment_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(connString))
            {
                SqlCommand cmd = new SqlCommand(
                    "UPDATE EquipmentMaster SET Equipment_Name=@Name WHERE Equipment_ID=@ID", con);

                cmd.Parameters.AddWithValue("@ID", hfEquipID.Value);
                cmd.Parameters.AddWithValue("@Name", txtEquipmentName.Text.Trim());

                con.Open();
                cmd.ExecuteNonQuery();
            }

            ScriptManager.RegisterStartupScript(this, GetType(), "z", "openEquipmentModal();", true);
        }

        protected void btnAddWorker_Click(object sender, EventArgs e)
        {
            Response.Redirect("AddService.aspx");
        }

        protected void btnAddEquipment_Click(object sender, EventArgs e)
        {
            Response.Redirect("Equipment.aspx");
        }
    }
}