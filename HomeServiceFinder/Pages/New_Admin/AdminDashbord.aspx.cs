using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.Script.Serialization;


namespace HomeServiceFinder.Pages.New_Admin
{
    public partial class AdminDashbord : BasePage
    {
        string connString = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CountUser();
                CountWorker();
                CountTodayBooking();
                CountTotalBooking();
                LoadServiceChart();
                LoadMonthlyChart();
            }
        }
        void LoadServiceChart()
        {
            using (SqlConnection con = new SqlConnection(connString))
            {
                SqlCommand cmd = new SqlCommand("Chart_Booking_By_Service", con);
                cmd.CommandType = CommandType.StoredProcedure;

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                List<string> labels = new List<string>();
                List<int> data = new List<int>();

                foreach (DataRow row in dt.Rows)
                {
                    labels.Add(row["Service_Name"].ToString());
                    data.Add(Convert.ToInt32(row["TotalBookings"]));
                }

                JavaScriptSerializer js = new JavaScriptSerializer();

                hfServiceLabels.Value = js.Serialize(labels);
                hfServiceData.Value = js.Serialize(data);
            }
        }

        void LoadMonthlyChart()
        {
            using (SqlConnection con = new SqlConnection(connString))
            {
                SqlCommand cmd = new SqlCommand("Chart_Monthly_Booking", con);
                cmd.CommandType = CommandType.StoredProcedure;

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                List<string> labels = new List<string>();
                List<int> data = new List<int>();

                foreach (DataRow row in dt.Rows)
                {
                    labels.Add(row["MonthName"].ToString());
                    data.Add(Convert.ToInt32(row["TotalBookings"]));
                }

                JavaScriptSerializer js = new JavaScriptSerializer();

                hfMonthLabels.Value = js.Serialize(labels);
                hfMonthData.Value = js.Serialize(data);
            }
        }


        void CountUser()
        {
            using (SqlConnection con = new SqlConnection(connString))
            {
                SqlCommand cmd = new SqlCommand("Count_User", con);
                cmd.CommandType = CommandType.StoredProcedure;

                con.Open();
                lblUserCount.Text = cmd.ExecuteScalar().ToString();
            }
        }
        void CountWorker()
        {
            using (SqlConnection con = new SqlConnection(connString))
            {
                SqlCommand cmd = new SqlCommand("Count_ALL_ServiceProvider", con);
                cmd.CommandType = CommandType.StoredProcedure;

                con.Open();
                lblWorkerCount.Text = cmd.ExecuteScalar().ToString();
            }
        }
        void CountTodayBooking()
        {

            using (SqlConnection con = new SqlConnection(connString))
            {
                SqlCommand cmd = new SqlCommand("Today_Booking", con);
                cmd.CommandType = CommandType.StoredProcedure;

                con.Open();
                lblTodayBookingCount.Text = cmd.ExecuteScalar().ToString();
            }
        }
        void CountTotalBooking()
        {

            using (SqlConnection con = new SqlConnection(connString))
            {
                SqlCommand cmd = new SqlCommand("TotalAll_Booking", con);
                cmd.CommandType = CommandType.StoredProcedure;

                con.Open();
                lblTotalBookingCount.Text = cmd.ExecuteScalar().ToString();
            }
        }
    }
}