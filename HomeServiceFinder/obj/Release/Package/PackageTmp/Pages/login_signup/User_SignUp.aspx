<%@ Page Title="User Sign Up" Language="C#" MasterPageFile="~/MasterPage/SignUp_Master.Master" AutoEventWireup="true"
    CodeBehind="User_SignUp.aspx.cs" Inherits="HomeServiceFinder.Pages.login_signup.User_SignUp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* Force page to fit and be unscrollable - Managed by Master Page now */
        /* Navigation Style (The User/Worker Pill) */
        .nav-container {
            display: flex;
            justify-content: center;
            gap: 5px;
            background: rgba(255, 255, 255, 0.1);
            padding: 5px;
            border-radius: 50px;
            width: fit-content;
            margin: 0 auto 15px auto;
        }

        .nav-link {
            padding: 6px 20px;
            border-radius: 50px;
            text-decoration: none;
            color: rgba(255, 255, 255, 0.6);
            font-size: 13px;
            transition: 0.3s;
        }

            .nav-link.active {
                background: #fff;
                color: #2e1a47;
                font-weight: bold;
            }

        /* Form Layout Adjustments */
        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 10px;
            text-align: left;
        }

            .form-grid > div {
                width: 100%;
                min-width: 0; /* Prevents flex/grid overflow issues */
            }

        @media (max-width: 768px) {
            .form-grid {
                grid-template-columns: 1fr;
            }
        }

        .full-row {
            grid-column: span 2;
        }

        .header-title {
            font-size: 22px;
            font-weight: bold;
            margin-bottom: 10px;
            letter-spacing: 1px;
            text-transform: uppercase;
            text-align: center;
            color: white;
        }

        .field-label {
            font-size: 11px;
            font-weight: 500;
            margin-bottom: 4px;
            display: block;
            color: rgba(255, 255, 255, 0.8);
            margin-left: 12px;
        }

        /* Pill Shaped Glass Inputs */
        .textbox {
            width: 100%; /* Ensures the input itself fills the wrapper */
            padding: 8px 15px 8px 40px;
            background: rgba(255, 255, 255, 0.15);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 50px;
            color: #fff;
            font-size: 13px;
            box-sizing: border-box; /* Crucial for correct width calculation */
        }

        /* Dropdown Options Visibility Fix */
        select.textbox option {
            background-color: #3d2b56;
            color: #fff;
        }

        /* AUTOFILL FIX: Keeps background transparent and text white */
        input:-webkit-autofill,
        input:-webkit-autofill:hover,
        input:-webkit-autofill:focus {
            -webkit-text-fill-color: #fff !important;
            -webkit-box-shadow: 0 0 0px 1000px rgba(60, 40, 90, 1) inset !important;
            transition: background-color 5000s ease-in-out 0s;
        }

        .input-wrapper {
            position: relative;
            width: 100%; /* ADD THIS: Forces the wrapper to fill the parent div */
        }

        .input-icon {
            position: absolute;
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: #fff;
            font-size: 13px;
            opacity: 0.7;
        }

        .error-text {
            color: #ff0000;
            font-size: 10px;
            display: block;
            margin-left: 15px;
            margin-top: 2px;
            font-weight: bold;
        }

        .signup-btn {
            grid-column: span 2;
            justify-self: center;
            width: 80%;
            background: linear-gradient(to right, #ff9944, #fc6b3f);
            color: white;
            padding: 10px;
            border: none;
            border-radius: 50px;
            font-size: 15px;
            font-weight: bold;
            text-transform: uppercase;
            cursor: pointer;
            margin-top: 5px;
            box-shadow: 0 5px 15px rgba(252, 107, 63, 0.3);
        }

        .login-link {
            grid-column: span 2;
            text-align: center;
            font-size: 12px;
            color: rgba(255, 255, 255, 0.7);
            margin-top: 5px;
        }

            .login-link a {
                color: #ff9944;
                text-decoration: none;
                font-weight: bold;
            }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="header-title">User Sign Up</div>

    <div class="nav-container">
        <a href="User_SignUp.aspx" class="nav-link active">User</a>
        <a href="Worker_SignUp.aspx" class="nav-link">Worker</a>
    </div>

    <div class="form-grid">
        <div class="full-row">
            <label class="field-label">Full Name</label>
            <div class="input-wrapper">
                <i class="fa-solid fa-user input-icon"></i>
                <asp:TextBox ID="User_Name_TextBox" runat="server" CssClass="textbox" placeholder="Full Name" />
            </div>
            <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="User_Name_TextBox"
                ErrorMessage="Name is required" Display="Dynamic" CssClass="error-text" ValidationGroup="signup" />
        </div>

        <div class="full-row">
            <label class="field-label">Email Address</label>
            <div class="input-wrapper">
                <i class="fa-solid fa-envelope input-icon"></i>
                <asp:TextBox ID="User_Email_TextBox" runat="server" CssClass="textbox" TextMode="Email"
                    placeholder="Email Address" />
            </div>
            <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="User_Email_TextBox"
                ErrorMessage="Email is required" Display="Dynamic" CssClass="error-text" ValidationGroup="signup" />
            <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="User_Email_TextBox"
                ErrorMessage="Invalid email format" Display="Dynamic" CssClass="error-text" ValidationGroup="signup"
                ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" />
        </div>

        <div>
            <label class="field-label">State</label>
            <div class="input-wrapper">
                <asp:DropDownList ID="StateList" runat="server" CssClass="textbox" AutoPostBack="true"
                    OnSelectedIndexChanged="BindCityList" Style="padding-left: 15px;">
                    <asp:ListItem Text="Select State" Value=""></asp:ListItem>
                </asp:DropDownList>
            </div>
            <asp:RequiredFieldValidator ID="rfvState" runat="server" ControlToValidate="StateList" InitialValue=""
                ErrorMessage="Select state" Display="Dynamic" CssClass="error-text" ValidationGroup="signup" />
        </div>

        <div>
            <label class="field-label">City</label>
            <div class="input-wrapper">
                <asp:DropDownList ID="CityList" runat="server" CssClass="textbox" Style="padding-left: 15px;">
                    <asp:ListItem Text="Select City" Value=""></asp:ListItem>
                </asp:DropDownList>
            </div>
            <asp:RequiredFieldValidator ID="rfvCity" runat="server" ControlToValidate="CityList" InitialValue=""
                ErrorMessage="Select city" Display="Dynamic" CssClass="error-text" ValidationGroup="signup" />
        </div>

        <div>
            <label class="field-label">Phone Number</label>
            <div class="input-wrapper">
                <i class="fa-solid fa-phone input-icon"></i>
                <asp:TextBox ID="User_Contact_TextBox" runat="server" CssClass="textbox no-spinners"
                    placeholder="Phone Number" TextMode="Number" MaxLength="10" />
            </div>
            <asp:RequiredFieldValidator ID="rfvPhone" runat="server" ControlToValidate="User_Contact_TextBox"
                ErrorMessage="Phone required" Display="Dynamic" CssClass="error-text" ValidationGroup="signup" />
            <asp:RegularExpressionValidator ID="revPhone" runat="server" ControlToValidate="User_Contact_TextBox"
                ErrorMessage="Must be 10 digits" Display="Dynamic" CssClass="error-text" ValidationGroup="signup"
                ValidationExpression="^[0-9]{10}$" />
        </div>

        <div>
            <label class="field-label">Address</label>
            <div class="input-wrapper">
                <i class="fa-solid fa-location-dot input-icon"></i>
                <asp:TextBox ID="User_Address_TextBox" runat="server" CssClass="textbox" placeholder="Address" />
            </div>
            <asp:RequiredFieldValidator ID="rfvAddress" runat="server" ControlToValidate="User_Address_TextBox"
                ErrorMessage="Address required" Display="Dynamic" CssClass="error-text" ValidationGroup="signup" />
        </div>

        <div>
            <label class="field-label">Password</label>
            <div class="input-wrapper">
                <i class="fa-solid fa-lock input-icon"></i>
                <asp:TextBox ID="User_Password_TextBox" runat="server" CssClass="textbox" TextMode="Password"
                    placeholder="Password" />
                <i id="togglePwd" class="fa-solid fa-eye pwd-toggle"
                    style="position: absolute; right: 15px; top: 50%; transform: translateY(-50%); cursor: pointer; color: white; opacity: 0.6;"></i>
            </div>
            <asp:RequiredFieldValidator ID="rfvPass" runat="server" ControlToValidate="User_Password_TextBox"
                ErrorMessage="Password required" Display="Dynamic" CssClass="error-text" ValidationGroup="signup" />
        </div>

        <div>
            <label class="field-label">Confirm Password</label>
            <div class="input-wrapper">
                <i class="fa-solid fa-lock input-icon"></i>
                <asp:TextBox ID="User_Confirm_Password_TextBox" runat="server" CssClass="textbox"
                    TextMode="Password" placeholder="Confirm Password" />
                <i id="toggleCPwd" class="fa-solid fa-eye pwd-toggle"
                    style="position: absolute; right: 15px; top: 50%; transform: translateY(-50%); cursor: pointer; color: white; opacity: 0.6;"></i>
            </div>
            <asp:RequiredFieldValidator ID="rfvCPass" runat="server"
                ControlToValidate="User_Confirm_Password_TextBox" ErrorMessage="Confirm required" Display="Dynamic"
                CssClass="error-text" ValidationGroup="signup" />
            <asp:CompareValidator ID="cvPass" runat="server" ControlToCompare="User_Password_TextBox"
                ControlToValidate="User_Confirm_Password_TextBox" ErrorMessage="Passwords match error"
                Display="Dynamic" CssClass="error-text" ValidationGroup="signup" />
        </div>

        <asp:Label ID="ErrorLabel" runat="server" CssClass="validation-error"
            Style="grid-column: span 2; text-align: center; color: #ff0000; font-size: 11px;" />

        <asp:Button ID="SignupButton" runat="server" CssClass="signup-btn" Text="Create Account"
            ValidationGroup="signup" OnClick="btnSignup_Click" />
    </div>

    <script>
        function setupToggle(toggleId, inputId) {
            const toggle = document.getElementById(toggleId);
            const input = document.getElementById(inputId);
            if (toggle && input) {
                toggle.addEventListener('click', function () {
                    const isPwd = input.getAttribute('type') === 'password';
                    input.setAttribute('type', isPwd ? 'text' : 'password');
                    this.classList.toggle('fa-eye');
                    this.classList.toggle('fa-eye-slash');
                });
            }
        }
        setupToggle('togglePwd', '<%= User_Password_TextBox.ClientID %>');
        setupToggle('toggleCPwd', '<%= User_Confirm_Password_TextBox.ClientID %>');
    </script>
</asp:Content>
