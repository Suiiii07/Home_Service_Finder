<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="loginPage.aspx.cs"
    Inherits="HomeServiceFinder.login_signup.WebForm1" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login - Home Service Finder</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />

    <style>
        /* 1. Background Setup */
        html, body {
            margin: 0;
            padding: 0;
            height: 100%;
            overflow: hidden;
        }

        body {
            display: flex;
            justify-content: center;
            align-items: center;
            background: radial-gradient(circle at center, #4b2a75 0%, #1a0a2e 100%);
            font-family: 'Segoe UI', Roboto, Helvetica, Arial, sans-serif;
        }

        /* 2. Glassmorphic Card */
        .login-card {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            -webkit-backdrop-filter: blur(10px);
            border: 2px solid rgba(255, 255, 255, 0.2);
            width: 420px;
            padding: 50px 40px;
            border-radius: 40px;
            box-shadow: 0 25px 50px rgba(0, 0, 0, 0.3);
            text-align: center;
            color: #fff;
        }

        .title {
            font-size: 28px;
            margin-bottom: 35px;
            font-weight: bold;
            color: #fff;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        /* 3. Inputs & Autofill Fix */
        .input-row {
            display: flex;
            align-items: center;
            padding: 12px 20px;
            margin-bottom: 8px;
            background: rgba(255, 255, 255, 0.2);
            border: 2px solid rgba(255, 165, 0, 0.4);
            border-radius: 50px;
            transition: all 0.3s ease;
            overflow: hidden;
            position: relative; /* Needed for absolute eye icon */
        }

            .input-row:focus-within {
                background: rgba(255, 255, 255, 0.25);
                border-color: #ffa500;
                box-shadow: 0 0 15px rgba(255, 165, 0, 0.5);
            }

        .input-icon {
            font-size: 18px;
            margin-right: 15px;
            color: #fff;
            opacity: 0.9;
        }

        .toggle-password {
            position: absolute;
            right: 20px;
            cursor: pointer;
            color: rgba(255, 255, 255, 0.7);
            transition: color 0.3s;
            z-index: 10;
        }

            .toggle-password:hover {
                color: #ffa500;
            }

        .textbox {
            flex: 1;
            border: none !important;
            outline: none !important;
            font-size: 16px;
            background: transparent !important;
            color: #fff !important;
            padding-right: 30px; /* Space for the eye */
        }

            .textbox::placeholder {
                color: rgba(255, 255, 255, 0.7);
            }

        /* Autofill White Background Fix */
        input:-webkit-autofill,
        input:-webkit-autofill:hover,
        input:-webkit-autofill:focus,
        input:-webkit-autofill:active {
            -webkit-box-shadow: 0 0 0px 1000px rgba(255, 255, 255, 0) inset !important;
            -webkit-text-fill-color: #ffffff !important;
            transition: background-color 5000s ease-in-out 0s;
        }

        /* 4. Buttons */
        .signup-btn {
            width: 60%;
            background: linear-gradient(to right, #ff9944, #fc6b3f);
            color: white;
            padding: 12px;
            border: none;
            border-radius: 50px;
            font-size: 18px;
            font-weight: bold;
            text-transform: uppercase;
            cursor: pointer;
            margin-top: 20px;
            transition: transform 0.2s, box-shadow 0.2s;
            box-shadow: 0 4px 15px rgba(252, 107, 63, 0.4);
        }

            .signup-btn:hover {
                transform: scale(1.05);
                box-shadow: 0 6px 20px rgba(252, 107, 63, 0.6);
            }

        /* 5. Modals */
        .modal-overlay {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: radial-gradient(circle at center, #4b2a75 0%, #1a0a2e 100%);
            z-index: 9999;
            justify-content: center;
            align-items: center;
        }

        .modal-content {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            border: 2px solid rgba(255, 255, 255, 0.2);
            padding: 40px;
            border-radius: 35px;
            width: 380px;
            text-align: center;
            color: white;
            box-shadow: 0 20px 40px rgba(0,0,0,0.5);
        }

        /* 6. OTP Box */
        .otp-container {
            display: flex;
            justify-content: space-between;
            margin: 25px 0;
        }

        .otp-box {
            width: 45px;
            height: 55px;
            border-radius: 12px;
            border: 2px solid rgba(255, 165, 0, 0.4);
            background: rgba(255, 255, 255, 0.1);
            color: white;
            text-align: center;
            font-size: 22px;
            font-weight: bold;
            outline: none;
            transition: all 0.3s;
        }

        /* 7. Toast & General Styling */
        .validation-error {
            color: #ff4d4d;
            font-size: 13px;
            margin-bottom: 10px;
            display: block;
        }

        .footer-text {
            margin-top: 20px;
            font-size: 15px;
            color: #fff;
        }

            .footer-text a {
                color: #ff9944;
                text-decoration: none;
                font-weight: bold;
            }

        .back-link {
            display: block;
            text-align: left;
            margin-bottom: 10px;
            font-size: 14px;
            color: rgba(255, 255, 255, 0.6);
            text-decoration: none;
        }

        #toast {
            visibility: hidden;
            min-width: 250px;
            background: linear-gradient(to right, #ff9944, #fc6b3f);
            color: white;
            text-align: center;
            border-radius: 50px;
            padding: 16px;
            position: fixed;
            z-index: 10001;
            bottom: 30px;
            left: 50%;
            transform: translateX(-50%);
            font-weight: bold;
        }

            #toast.show {
                visibility: visible;
                animation: fadein 0.5s, fadeout 0.5s 2.5s;
            }

        @keyframes fadein {
            from {
                bottom: 0;
                opacity: 0;
            }

            to {
                bottom: 30px;
                opacity: 1;
            }
        }

        @keyframes fadeout {
            from {
                bottom: 30px;
                opacity: 1;
            }

            to {
                bottom: 0;
                opacity: 0;
            }
        }

        a i:hover {
            color: #ffa500;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">
        <asp:ScriptManager runat="server" EnablePartialRendering="true" />

        <asp:UpdateProgress ID="updProgLogin" runat="server" AssociatedUpdatePanelID="">
            <ProgressTemplate>
                <div class="bg-white position-fixed top-0 start-0 w-100 vh-100
            d-flex align-items-center justify-content-center"
                    style="z-index: 99999;">
                    <div class="spinner-grow text-primary" role="status"></div>
                </div>
            </ProgressTemplate>
        </asp:UpdateProgress>






        <asp:UpdatePanel ID="updLogin" runat="server">
            <ContentTemplate>
                <div class="login-card">
                    <div class="title">Login Account</div>
                    <a href="../User/user_dashboard.aspx" style="position: absolute; top: 25px; left: 30px; color: white; lighting-color: white; font-size: 20px; opacity: 0.8;">
                        <i class="fa-solid fa-house"></i>
                    </a>

                    <div class="input-row">
                        <i class="fa-solid fa-user input-icon"></i>
                        <asp:TextBox ID="txtContact" runat="server" CssClass="textbox" placeholder="Email" autocomplete="username" />
                    </div>
                    <asp:RequiredFieldValidator ID="rfvContact" ControlToValidate="txtContact" CssClass="validation-error"
                        ErrorMessage="Email is required." ValidationGroup="login" Display="Dynamic" runat="server" />

                    <div class="input-row" style="margin-top: 15px;">
                        <i class="fa-solid fa-lock input-icon"></i>
                        <asp:TextBox ID="txtPassword" runat="server" CssClass="textbox" TextMode="Password" placeholder="Enter Password" autocomplete="current-password" />
                        <i class="fa-solid fa-eye-slash toggle-password" onclick="togglePasswordVisibility('<%= txtPassword.ClientID %>', this)"></i>
                    </div>
                    <asp:RequiredFieldValidator ID="rfvPassword" ControlToValidate="txtPassword" CssClass="validation-error"
                        ErrorMessage="Password is required." ValidationGroup="login" Display="Dynamic" runat="server" />

                    <asp:Button ID="btnlogin" runat="server" CssClass="signup-btn" Text="Login" ValidationGroup="login" OnClick="btnlogin_Click" />

                    <div style="margin-top: 15px;">
                        <a href="javascript:void(0)"
                            onclick="openModal('emailModal')"
                            style="color: rgba(255,255,255,0.7); text-decoration: none; font-size: 14px;">Forgot Password?
                        </a>


                    </div>

                    <div class="footer-text">
                        Don't have an account? <a href="User_SignUp.aspx">Sign Up</a>
                    </div>

                    <div style="text-align: center; margin-top: 10px;">
                        <asp:Label ID="lblMessage" runat="server" CssClass="validation-error" EnableViewState="false" />
                    </div>
                </div>

                <div id="emailModal" class="modal-overlay">
                    <div class="modal-content">
                        <h2 style="margin-top: 0;">Reset Password</h2>
                        <p style="opacity: 0.8; font-size: 14px;">Enter your registered email to receive an OTP.</p>
                        <div class="input-row">
                            <i class="fa-solid fa-envelope input-icon"></i>
                            <asp:TextBox ID="txtForgotEmail" runat="server" CssClass="textbox"
                                placeholder="Email Address" onkeydown="if(event.keyCode==13){sendOTPRequest(); return false;}" />
                        </div>
                        <button type="button" class="signup-btn" onclick="sendOTPRequest()">Send OTP</button>
                        <div style="margin-top: 20px;">
                            <a href="javascript:void(0)" onclick="closeModal('emailModal')" style="color: white; opacity: 0.6; text-decoration: none;">Cancel</a>
                        </div>
                    </div>
                </div>

                <div id="otpModal" class="modal-overlay">
                    <div class="modal-content">
                        <h2 style="margin-top: 0;">Verification</h2>
                        <p style="opacity: 0.8; font-size: 14px;">Enter the 6-digit code sent to your email.</p>
                        <div class="otp-container">
                            <input type="text" class="otp-box" maxlength="1" id="otp1" oninput="validateDigit(this); moveNext(this, 'otp2')" onkeydown="moveBack(event, 'otp1', null)" />
                            <input type="text" class="otp-box" maxlength="1" id="otp2" oninput="validateDigit(this); moveNext(this, 'otp3')" onkeydown="moveBack(event, 'otp2', 'otp1')" />
                            <input type="text" class="otp-box" maxlength="1" id="otp3" oninput="validateDigit(this); moveNext(this, 'otp4')" onkeydown="moveBack(event, 'otp3', 'otp2')" />
                            <input type="text" class="otp-box" maxlength="1" id="otp4" oninput="validateDigit(this); moveNext(this, 'otp5')" onkeydown="moveBack(event, 'otp4', 'otp3')" />
                            <input type="text" class="otp-box" maxlength="1" id="otp5" oninput="validateDigit(this); moveNext(this, 'otp6')" onkeydown="moveBack(event, 'otp5', 'otp4')" />
                            <input type="text" class="otp-box" maxlength="1" id="otp6" oninput="validateDigit(this); moveNext(this, '')" onkeydown="moveBack(event, 'otp6', 'otp5')" />
                        </div>
                        <button type="button" class="signup-btn" onclick="verifyOTPFinal()">Verify OTP</button>
                        <div style="margin-top: 20px;">
                            <a href="javascript:void(0)" style="color: white; opacity: 0.6; text-decoration: none;">Cancel</a>
                        </div>
                    </div>
                </div>

                <div id="passwordModal" class="modal-overlay">
                    <div class="modal-content">
                        <h2 style="margin-top: 0;">Create New Password</h2>
                        <p style="opacity: 0.8; font-size: 14px;">Set a strong password for your account.</p>

                        <div class="input-row">
                            <i class="fa-solid fa-lock input-icon"></i>
                            <asp:TextBox ID="txtNewPassword" runat="server" CssClass="textbox" TextMode="Password" placeholder="New Password" />
                            <i class="fa-solid fa-eye-slash toggle-password" onclick="togglePasswordVisibility('<%= txtNewPassword.ClientID %>', this)"></i>
                        </div>

                        <div class="input-row" style="margin-top: 10px;">
                            <i class="fa-solid fa-circle-check input-icon"></i>
                            <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="textbox" TextMode="Password" placeholder="Confirm Password" />
                            <i class="fa-solid fa-eye-slash toggle-password" onclick="togglePasswordVisibility('<%= txtConfirmPassword.ClientID %>', this)"></i>
                        </div>

                        <button type="button" class="signup-btn" onclick="submitNewPassword()">Update Password</button>
                        <div style="margin-top: 20px;">
                            <a href="javascript:void(0)" onclick="closeModal('passwordModal')" style="color: white; opacity: 0.6; text-decoration: none;">Cancel</a>
                        </div>
                    </div>
                </div>
                <asp:HiddenField ID="hfOtp" runat="server" />
                <asp:HiddenField ID="hfOtpVerified" runat="server" Value="false" />

                <asp:Button ID="btnSendOtpInternal" runat="server"
                    OnClick="btnSendOtp_Click" Style="display: none" />

                <asp:Button ID="btnVerifyOtpInternal" runat="server"
                    OnClick="btnVerifyOtp_Click" Style="display: none" />

                <asp:Button ID="btnResetPasswordInternal" runat="server"
                    OnClick="btnResetPassword_Click" Style="display: none" />
            </ContentTemplate>
        </asp:UpdatePanel>
        <div id="toast">Message here</div>
    </form>

    <script>
        // Modal & OTP Handlers
        function openModal(id) {
            document.getElementById(id).style.display = 'flex';

            if (id === 'otpModal') {
                for (let i = 1; i <= 6; i++) {
                    document.getElementById('otp' + i).value = '';
                }
            }
        }

        function closeModal(id) { document.getElementById(id).style.display = 'none'; }
        function validateDigit(input) { input.value = input.value.replace(/[^0-9]/g, ''); }

        // Eye Icon Toggle Function
        function togglePasswordVisibility(inputId, icon) {
            var passInput = document.getElementById(inputId);
            if (passInput.type === "password") {
                passInput.type = "text";
                icon.classList.remove("fa-eye-slash");
                icon.classList.add("fa-eye");
            } else {
                passInput.type = "password";
                icon.classList.remove("fa-eye");
                icon.classList.add("fa-eye-slash");
            }
        }

        function showToast(message) {
            var x = document.getElementById("toast");
            x.innerText = message;
            x.className = "show";
            setTimeout(function () { x.className = x.className.replace("show", ""); }, 3000);
        }

        function sendOTPRequest() {
            var email = document.getElementById('<%= txtForgotEmail.ClientID %>').value;
            var emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

            if (email === "" || !emailPattern.test(email)) {
                showToast("Please enter a valid email");
                return;
            }

            // 🔥 DO NOT open any modal here
            document.getElementById('<%= btnSendOtpInternal.ClientID %>').click();
        }



        function moveNext(current, nextFieldID) {
            if (current.value.length >= 1 && nextFieldID !== "") {
                document.getElementById(nextFieldID).focus();
            }
        }

        function moveBack(event, currentID, prevFieldID) {
            if (event.key === "Backspace") {
                const current = document.getElementById(currentID);
                if (current.value === "" && prevFieldID !== null) {
                    document.getElementById(prevFieldID).focus();
                }
            }
        }

        function verifyOTPFinal() {
            let otp = "";
            for (let i = 1; i <= 6; i++) {
                otp += document.getElementById('otp' + i).value;
            }

            if (otp.length < 6) {
                showToast("Please enter all 6 digits");
                return;
            }

            // 🔥 Send OTP to server
            document.getElementById('<%= hfOtp.ClientID %>').value = otp;
            document.getElementById('<%= btnVerifyOtpInternal.ClientID %>').click();
        }


        function submitNewPassword() {
            var pass = document.getElementById('<%= txtNewPassword.ClientID %>').value;
            var confirm = document.getElementById('<%= txtConfirmPassword.ClientID %>').value;

            if (pass.length < 6) {
                showToast("Password must be at least 6 characters");
                return;
            }

            if (pass !== confirm) {
                showToast("Passwords do not match!");
                return;
            }

            // 🔥 Call server
            document.getElementById('<%= btnResetPasswordInternal.ClientID %>').click();
        }



    </script>
    <script type="text/javascript">
        // Immediately push the user forward if they try to come back to the login page while active
        // OR prevent them from going back to the dashboard once they are here
        function preventBack() { window.history.forward(); }
        setTimeout("preventBack()", 0);
        window.onunload = function () { null };
    </script>

</body>
</html>