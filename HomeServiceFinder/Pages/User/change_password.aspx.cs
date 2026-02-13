using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Net.Mail;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace HomeServiceFinder.Pages.User
{
    public partial class change_password : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            if (!IsPostBack)
            {
                btnLogout.Visible = Session["UserID"] != null;
            }
            else
            {
                // If OTP already verified, make sure password fields show correctly after postback
                if (Session["OTP_Verified"] != null)
                {
                    ScriptManager.RegisterStartupScript(
                        this,
                        GetType(),
                        "RestoreOtpUI",
                        @"
        $('#getOtpArea').hide();
        $('#otpVerificationArea').show();
        $('#passwordResetFields').show();
        $('#btnVerifyOtp').hide();
        $('#resendBtn').hide();
        $('#forgotPasswordModal').modal('show');
        ",
                        true
                    );
                }

            }

        }


        string constr = ConfigurationManager.ConnectionStrings["mycon"].ConnectionString;


        protected void btnUpdatePassword_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            if (Session["UserID"] == null)
            {
                ShowError("Session expired. Please login again.");
                return;
            }

            using (SqlConnection con = new SqlConnection(constr))
            using (SqlCommand cmd = new SqlCommand("User_Change_Password", con))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@User_ID", Session["UserID"]);
                cmd.Parameters.AddWithValue("@Old_Password", txtCurrentPass.Text);
                cmd.Parameters.AddWithValue("@New_Password", txtNewPass.Text);

                con.Open();
                string result = cmd.ExecuteScalar()?.ToString();

                if (result == "SUCCESS")
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "ok",
                        @"Swal.fire({
                    title: 'Success!',
                    text: 'Password updated successfully',
                    icon: 'success'
                }).then(() => {
                    window.location.href = 'profile.aspx';
                });", true);
                }
                else
                {
                    ShowError("Current password is incorrect");
                }
            }
        }

        private void SendOtpEmail()
        {
            Random rnd = new Random();
            string otp = rnd.Next(100000, 999999).ToString();

            Session["OTP"] = otp;
            Session["OTP_Expiry"] = DateTime.Now.AddMinutes(2);

            MailMessage mail = new MailMessage
            {
                From = new MailAddress("homeservicefinder999@gmail.com"),
                Subject = "Password Reset OTP",
                IsBodyHtml = true,
                Body = $"<h3>Your OTP is</h3><h1>{otp}</h1><p>Valid for 2 minutes</p>"
            };

            mail.To.Add(Session["UserEmail"].ToString());
            new SmtpClient().Send(mail);
        }

        protected void btnVerifyOtpInternal_Click(object sender, EventArgs e)
        {
            VerifyOtp();
        }


        protected void btnSendOtp_Click(object sender, EventArgs e)
        {
            SendOtpEmail();

            // SERVER SIDE CONTROL OF VISIBILITY
            getOtpArea.Visible = false;       // Hide "Get OTP"
            otpVerificationArea.Visible = true; // Show "Enter OTP"

            // Ensure button and resend link are visible
            btnVerifyContainer.Visible = true;
            resendContainer.Visible = true;
            passwordResetFields.Visible = false; // Keep password fields hidden

            // Only inject the timer script and modal show
            ScriptManager.RegisterStartupScript(this, GetType(), "ShowOtpUI",
                "startTimer(60); $('#forgotPasswordModal').modal('show');", true);

            updForgotPassword.Update();
        }


        private void VerifyOtp()
        {
            if (Session["OTP"] == null || Session["OTP_Expiry"] == null)
            {
                ShowError("OTP expired. Please resend.");
                return;
            }

            if (DateTime.Now > (DateTime)Session["OTP_Expiry"])
            {
                ShowError("OTP expired.");
                return;
            }

            if (hfOtp.Value == Session["OTP"].ToString())
            {
                Session["OTP_Verified"] = true;
                hfOtpVerified.Value = "true";

                // 1. Change UI Visibility
                getOtpArea.Visible = false;
                otpVerificationArea.Visible = true; // Still visible to show "Verified" status
                btnVerifyContainer.Visible = false; // Hide Verify Button
                resendContainer.Visible = false;    // Hide Resend Link
                passwordResetFields.Visible = true; // Show New Password inputs

                // 2. Clear Timer and inputs via JavaScript
                ScriptManager.RegisterStartupScript(this, GetType(), "SuccessUI",
                    @"clearInterval(timerInterval); 
              $('#timerContainer').hide(); 
              $('.otp-input').addClass('is-valid').prop('disabled', true);
              $('#forgotPasswordModal').modal('show');", true);

                updForgotPassword.Update();
            }
            else
            {
                ShowError("Invalid OTP");
            }
        }



        private void ShowError(string msg)
        {
            ScriptManager.RegisterStartupScript(this, GetType(), "e",
                $"Swal.fire('Error','{msg}','error');", true);
        }

        private void ShowSuccess(string msg)
        {
            ScriptManager.RegisterStartupScript(this, GetType(), "s",
                $"Swal.fire('Success','{msg}','success');", true);
        }

        protected void btnResetPassword_Click(object sender, EventArgs e)
        {
            // 1. Check OTP Verification
            if (Session["OTP_Verified"] == null)
            {
                ShowError("Please verify OTP first");
                return;
            }

            // 2. Validate Password Match
            if (txtForgotNewPass.Text != txtForgotConfirmPass.Text)
            {
                ShowError("Passwords do not match");
                return;
            }

            try
            {
                // 3. Update Database
                UpdateUserPassword();

                // 4. Clear Session Data
                Session.Remove("OTP");
                Session.Remove("OTP_Expiry");
                Session.Remove("OTP_Verified"); // Clean this up too

                // 5. Success Popup with Redirect
                // We inject a specific script here that redirects AFTER the 'OK' click
                string script = @"
            $('#forgotPasswordModal').modal('hide'); 
            Swal.fire({
                title: 'Success!',
                text: 'Your password has been reset successfully.',
                icon: 'success',
                confirmButtonText: 'OK'
            }).then((result) => {
                if (result.isConfirmed) {
                    window.location.href = 'profile.aspx';
                }
            });";

                ScriptManager.RegisterStartupScript(this, GetType(), "redirectSuccess", script, true);
            }
            catch (Exception ex)
            {
                ShowError("Something went wrong: " + ex.Message);
            }
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("profile.aspx");
        }


        private void UpdateUserPassword()
        {
            using (SqlConnection con = new SqlConnection(constr))
            using (SqlCommand cmd = new SqlCommand("User_Reset_Password", con))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@User_ID", Session["UserID"]);
                cmd.Parameters.AddWithValue("@New_Password", txtForgotNewPass.Text);

                con.Open();
                cmd.ExecuteNonQuery();
            }
        }




        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();

            Response.Redirect("~/Pages/login_signup/loginPage.aspx");
        }
    }
}