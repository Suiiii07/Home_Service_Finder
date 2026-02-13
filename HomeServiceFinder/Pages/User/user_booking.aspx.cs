//using DevNoProject.Pages.User;
using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Net.Mail;
using System.Threading.Tasks;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace HomeServiceFinder.Pages.User
{
    public partial class user_booking : BasePage
    {
        private string constr = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;
        private int PageSize = 5;

        protected void Page_Load(object sender, EventArgs e)
        {
            Response.Cache.SetCacheability(HttpCacheability.NoCache);
            Response.Cache.SetNoStore();
            Response.Cache.SetExpires(DateTime.UtcNow.AddHours(-1));
            Response.Cache.SetRevalidation(HttpCacheRevalidation.AllCaches);

            if (!IsPostBack)
            {
                LoadBookings(0);
                btnLogout.Visible = Session["UserID"] != null;
            }
        }
        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();

            Response.Cache.SetCacheability(HttpCacheability.NoCache);
            Response.Cache.SetNoStore();

            Response.Redirect("~/Pages/login_signup/loginPage.aspx");
        }

        private void LoadBookings(int pageIndex)
        {
            using (SqlConnection con = new SqlConnection(constr))
            using (SqlCommand cmd = new SqlCommand("View_User_Booking_Details", con))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@User_ID", Session["UserID"]);

                DataTable dt = new DataTable();
                new SqlDataAdapter(cmd).Fill(dt);

                if (!dt.Columns.Contains("ShowAction"))
                    dt.Columns.Add("ShowAction", typeof(bool));


                // 🔴 ADD HERE (VERY IMPORTANT)
                if (!dt.Columns.Contains("ShowRating"))
                    dt.Columns.Add("ShowRating", typeof(bool));

                // TEMP DEBUG



                // Existing UI helper columns
                dt.Columns.Add("StatusClass");
                dt.Columns.Add("ActionText");
                dt.Columns.Add("ActionClass");

                // 🔁 NOW loop through rows
                foreach (DataRow row in dt.Rows)
                {
                    string status = row["Booking_Status"].ToString();

                    int userRating = row["Booking_Rating"] == DBNull.Value
                        ? 0
                        : Convert.ToInt32(row["Booking_Rating"]);

                    switch (status)
                    {
                        case "Completed":
                            row["StatusClass"] = "status-completed";
                            row["ActionText"] = "";
                            row["ActionClass"] = "";

                            row["ShowRating"] = true;   // always show stars
                            row["ShowAction"] = false;
                            break;

                        case "Pending":
                            row["StatusClass"] = "status-pending";
                            row["ActionText"] = "Cancel";
                            row["ActionClass"] = "btn btn-danger btn-sm";
                            row["ShowRating"] = false;
                            row["ShowAction"] = true;
                            break;

                        case "Accepted":
                            row["StatusClass"] = "status-accepted";
                            row["ActionText"] = "Cancel";
                            row["ActionClass"] = "btn btn-warning btn-sm";
                            row["ShowRating"] = false;
                            row["ShowAction"] = true;
                            break;

                        default:
                            row["StatusClass"] = "status-cancelled";
                            row["ActionText"] = "-";
                            row["ActionClass"] = "btn btn-secondary btn-sm disabled";
                            row["ShowRating"] = false;
                            row["ShowAction"] = true;
                            break;
                    }
                }



                // paging + bind (unchanged)
                PagedDataSource pds = new PagedDataSource
                {
                    DataSource = dt.DefaultView,
                    AllowPaging = true,
                    PageSize = PageSize,
                    CurrentPageIndex = pageIndex
                };

                rptBookings.DataSource = pds;
                rptBookings.DataBind();

                ViewState["CurrentPage"] = pageIndex;
                ViewState["TotalPages"] = pds.PageCount;

                // 🔹 Pagination UI update (ADD HERE)
                btnPrev.Enabled = pageIndex > 0;
                btnNext.Enabled = pageIndex < pds.PageCount - 1;

                lblPageInfo.Text = $"Page {pageIndex + 1} of {pds.PageCount}";

            }
        }

        protected void btnPrev_Click(object sender, EventArgs e)
        {
            int pageIndex = (int)ViewState["CurrentPage"];
            if (pageIndex > 0)
            {
                pageIndex--;
                LoadBookings(pageIndex);
            }
        }

        protected void btnNext_Click(object sender, EventArgs e)
        {
            int pageIndex = (int)ViewState["CurrentPage"];
            int totalPages = (int)ViewState["TotalPages"];

            if (pageIndex < totalPages - 1)
            {
                pageIndex++;
                LoadBookings(pageIndex);
            }
        }


        protected void Rate_Command(object sender, CommandEventArgs e)
        {
            string[] args = e.CommandArgument.ToString().Split('|');
            int bookingId = Convert.ToInt32(args[0]);
            int rating = Convert.ToInt32(args[1]);

            using (SqlConnection con = new SqlConnection(constr))
            {
                SqlCommand cmd = new SqlCommand("User_Update_Rating", con);
                cmd.CommandType = CommandType.StoredProcedure;

                cmd.Parameters.AddWithValue("@Booking_ID", bookingId);
                cmd.Parameters.AddWithValue("@Booking_Rating", rating);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            hdnRatingSuccess.Value = "1";
            LoadBookings((int)ViewState["CurrentPage"]);

        }

        protected void rptBookings_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType == ListItemType.Item ||
                e.Item.ItemType == ListItemType.AlternatingItem)
            {
                DataRowView row = (DataRowView)e.Item.DataItem;

                int bookingId = Convert.ToInt32(row["Booking_ID"]);

                // ✅ SAFE NULL HANDLING
                int userRating = row["Booking_Rating"] == DBNull.Value
                    ? 0
                    : Convert.ToInt32(row["Booking_Rating"]);

                Repeater rptStars = (Repeater)e.Item.FindControl("rptStars");
                rptStars.DataSource = new int[] { 1, 2, 3, 4, 5 };
                rptStars.DataBind();

                for (int i = 0; i < rptStars.Items.Count; i++)
                {
                    LinkButton star =
                        (LinkButton)rptStars.Items[i].FindControl("lnkStar");

                    int starValue = i + 1;
                    star.CommandArgument = bookingId + "|" + starValue;

                    // ⭐ Highlight current rating
                    star.CssClass = starValue <= userRating
                        ? "star filled"
                        : "star";
                }


            }
        }





        protected void btnAction_Command(object sender, CommandEventArgs e)
        {
            int bookingId = Convert.ToInt32(e.CommandArgument);

            try
            {
                string userEmail = "", spEmail = "", spName = "", timeSlot = "", visitDate = "";

                using (SqlConnection con = new SqlConnection(constr))
                {
                    con.Open();

                    // 🔹 GET DETAILS
                    SqlCommand getCmd = new SqlCommand("Get_Booking_Cancel_Details", con);
                    getCmd.CommandType = CommandType.StoredProcedure;
                    getCmd.Parameters.AddWithValue("@Booking_ID", bookingId);

                    DataTable dt = new DataTable();
                    new SqlDataAdapter(getCmd).Fill(dt);

                    if (dt.Rows.Count == 0)
                    {
                        lblMessage2.Text = "Booking not found.";
                        return;
                    }

                    if (dt.Rows[0]["Booking_Status"].ToString() != "Pending" &&
                            dt.Rows[0]["Booking_Status"].ToString() != "Accepted")
                    {
                        lblMessage2.Text = "This booking cannot be cancelled.";
                        return;
                    }

                    userEmail = dt.Rows[0]["UserEmail"].ToString();
                    spEmail = dt.Rows[0]["ProviderEmail"].ToString();
                    spName = dt.Rows[0]["ProviderName"].ToString();
                    timeSlot = dt.Rows[0]["Time_Slot"].ToString();
                    visitDate = Convert.ToDateTime(dt.Rows[0]["Visiting_DateTime"]).ToString("dd MMM yyyy");

                    // 🔹 DELETE BOOKING
                    SqlCommand delCmd = new SqlCommand("User_Cancle_Booking", con);
                    delCmd.CommandType = CommandType.StoredProcedure;
                    delCmd.Parameters.AddWithValue("@Booking_ID", bookingId);
                    delCmd.ExecuteNonQuery();
                }

                Task.Run(() =>
                {
                    SendCancelEmailToUser(userEmail, visitDate, timeSlot, spName);
                    SendCancelEmailToProvider(spEmail, visitDate, timeSlot, userEmail);
                });

                lblMessage.Text = "<div class='alert alert-success'>Booking cancelled successfully.</div>";
                LoadBookings((int)ViewState["CurrentPage"]);
            }
            catch (Exception ex)
            {
                lblMessage2.Text = "ERROR: " + ex.Message;
            }
        }

        private void SendCancelEmailToUser(string email, string date, string time, string provider)
        {
            MailMessage mail = new MailMessage
            {
                From = new MailAddress("homeservicefinder999@gmail.com"),
                Subject = "Booking Cancelled - HomeServiceFinder",
                IsBodyHtml = true,
                Body = $@"
                    <h3>Booking Cancelled</h3>
                    <p>Your booking with <b>{provider}</b> has been cancelled.</p>
                    <p><b>Date:</b> {date}</p>
                    <p><b>Time:</b> {time}</p>"
            };
            mail.To.Add(email);
            new SmtpClient().Send(mail);
        }

        private void SendCancelEmailToProvider(string email, string date, string time, string userEmail)
        {
            MailMessage mail = new MailMessage
            {
                From = new MailAddress("homeservicefinder999@gmail.com"),
                Subject = "Booking Cancelled by User",
                IsBodyHtml = true,
                Body = $@"
                    <h3>Booking Cancelled</h3>
                    <p>User <b>{userEmail}</b> cancelled the booking.</p>
                    <p><b>Date:</b> {date}</p>
                    <p><b>Time:</b> {time}</p>"
            };
            mail.To.Add(email);
            new SmtpClient().Send(mail);
        }
    }
}
