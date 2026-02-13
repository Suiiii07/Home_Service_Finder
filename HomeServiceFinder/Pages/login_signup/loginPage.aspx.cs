using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Net.Mail;
using System.Web.UI;

namespace HomeServiceFinder.login_signup
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        string constr = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["UserID"] != null && Session["UserRole"] != null)
                {
                    if (Session["UserRole"].ToString() == "Admin")
                        Response.Redirect("~/Pages/New_Admin/admin_dashboard.aspx");
                    else if (Session["UserRole"].ToString() == "User")
                        Response.Redirect("~/Pages/User/user_dashboard.aspx");
                    else if (Session["UserRole"].ToString() == "Worker")
                        Response.Redirect("~/Pages/Service_Provider/service_provider_booking.aspx");
                }
            }
        }


        protected void btnSendOtp_Click(object sender, EventArgs e)
        {
            string email = txtForgotEmail.Text.Trim();

            try
            {
                Random rnd = new Random();
                string otp = rnd.Next(100000, 999999).ToString();

                Session["FP_Email"] = email;
                Session["FP_OTP"] = otp;
                Session["FP_Expiry"] = DateTime.Now.AddMinutes(5);

                MailMessage mail = new MailMessage("homeservicefinder999@gmail.com", email);
                mail.Subject = "Password Reset OTP";
                mail.Body = $"Your OTP is <b>{otp}</b>. It expires in 5 minutes.";
                mail.IsBodyHtml = true;

                SmtpClient smtp = new SmtpClient();
                smtp.Send(mail);

                // 🔥 THIS IS WHAT PREVENTS PAGE RESET FEELING
                ScriptManager.RegisterStartupScript(
                    this,
                    GetType(),
                    "openOtp",
                    "openModal('otpModal'); showToast('OTP sent successfully');",
                    true
                );
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(
                    this,
                    GetType(),
                    "error",
                    "openModal('emailModal'); showToast('Failed to send OTP');",
                    true
                );
            }
        }


        protected void btnVerifyOtp_Click(object sender, EventArgs e)
        {
            if (Session["FP_OTP"] == null ||
                DateTime.Now > (DateTime)Session["FP_Expiry"])
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "e",
                    "showToast('OTP expired');", true);
                return;
            }

            if (hfOtp.Value == Session["FP_OTP"].ToString())
            {
                Session["FP_Verified"] = true;
                ScriptManager.RegisterStartupScript(this, GetType(), "ok",
                    "closeModal('otpModal'); openModal('passwordModal');", true);
            }
            else
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "e",
                    "showToast('Invalid OTP');", true);
            }
        }

        protected void btnResetPassword_Click(object sender, EventArgs e)
        {
            // ❌ WRONG: showToast("Verify OTP first");

            if (Session["FP_Verified"] == null)
            {
                ScriptManager.RegisterStartupScript(
                    this,
                    GetType(),
                    "otpError",
                    "showToast('Verify OTP first');",
                    true
                );
                return;
            }

            using (SqlConnection con = new SqlConnection(constr))
            using (SqlCommand cmd = new SqlCommand("User_Reset_Password_ByEmail", con))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@Email", Session["FP_Email"].ToString());
                cmd.Parameters.AddWithValue("@NewPassword", txtNewPassword.Text);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            // Clear sessions
            Session.Remove("FP_Email");
            Session.Remove("FP_OTP");
            Session.Remove("FP_Expiry");
            Session.Remove("FP_Verified");

            ScriptManager.RegisterStartupScript(
                this,
                GetType(),
                "success",
                "showToast('Password updated successfully'); closeModal('passwordModal');",
                true
            );
        }



        protected void btnlogin_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            try
            {
                string username = txtContact.Text.Trim();
                string password = txtPassword.Text.Trim();   // ✅ FIXED ID

                using (SqlConnection con = new SqlConnection(constr))
                using (SqlCommand cmd = new SqlCommand("LoginSP", con))
                {
                    cmd.CommandType = CommandType.StoredProcedure;

                    cmd.Parameters.Add("@username", SqlDbType.NVarChar, 100).Value = username;
                    cmd.Parameters.Add("@password", SqlDbType.NVarChar, 100).Value = password;

                    con.Open();

                    SqlDataReader dr = cmd.ExecuteReader();

                    if (dr.Read())
                    {
                        Session["UserID"] = dr["User_ID"].ToString();
                        Session["UserRole"] = dr["User_Role"].ToString();
                        Session["UserEmail"] = username.ToString();


                        lblMessage.CssClass = "success-msg";
                        lblMessage.Text = "Login successful! Redirecting...";

                        if (dr["User_Role"].ToString() == "Admin")
                        {
                            Response.Redirect("~/Pages/New_Admin/AdminDashbord.aspx");
                        }
                        else if (dr["User_Role"].ToString() == "User")
                        {
                            Response.Redirect("~/Pages/User/user_dashboard.aspx");
                        }
                        else if (dr["User_Role"].ToString() == "Worker")
                        {
                            if (dr["SP_Status"].ToString() == "Pending")
                            {
                                Response.Redirect("Waiting_ServiceProvider.aspx");
                            }
                            else if (dr["SP_Status"].ToString() == "Rejected")
                            {
                                Response.Write("<script>Swal.fire({\r\n  icon: 'error',\r\n  title: 'Request Declined',\r\n  text: 'Your request could not be approved at this time.',\r\n  confirmButtonColor: '#d33',\r\n  confirmButtonText: 'Understood'\r\n});</script>");
                            }
                            else if (dr["SP_Status"].ToString() == "Approved")
                            {
                                Response.Redirect("~/Pages/Service_Provider/service_provider_booking.aspx");
                            }

                        }


                    }
                    else
                    {
                        lblMessage.Text = "Invalid email/phone or password!";
                    }
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Something went wrong. Try again later!<br>" + ex;
            }
        }
    }
}
