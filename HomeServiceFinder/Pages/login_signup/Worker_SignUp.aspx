<%@ Page Title="Worker Sign Up" Language="C#" MasterPageFile="~/MasterPage/SignUp_Master.Master" AutoEventWireup="true"
    CodeBehind="Worker_SignUp.aspx.cs" Inherits="HomeServiceFinder.Pages.login_signup.Worker_SignUp" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
        <style>
            /* --- 1. GLOBAL & AUTOFILL FIXES --- */
            input:-webkit-autofill,
            input:-webkit-autofill:hover,
            input:-webkit-autofill:focus {
                -webkit-text-fill-color: white !important;
                -webkit-box-shadow: 0 0 0px 1000px #3d2b56 inset !important;
                transition: background-color 5000s ease-in-out 0s;
            }

            select.textbox {
                padding-left: 45px !important;
                /* Make room for the icon */
                cursor: pointer;
                background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='12' fill='white' viewBox='0 0 16 16'%3E%3Cpath d='M7.247 11.14 2.451 5.658C1.885 5.013 2.345 4 3.204 4h9.592a1 1 0 0 1 .753 1.659l-4.796 5.48a1 1 0 0 1-1.506 0z'/%3E%3C/svg%3E");
                background-repeat: no-repeat;
                background-position: calc(100% - 15px) center;
            }

            select.textbox option {
                background-color: #3d2b56;
                /* Match your background */
                color: white;
                padding: 10px;
            }

            /* --- 2. PROGRESS INDICATOR --- */
            .progress-indicator {
                display: flex;
                justify-content: center;
                align-items: center;
                margin-bottom: 25px;
                gap: 12px;
            }

            .progress-step {
                width: 32px;
                height: 32px;
                border-radius: 50%;
                background: rgba(255, 255, 255, 0.1);
                color: rgba(255, 255, 255, 0.6);
                display: flex;
                align-items: center;
                justify-content: center;
                font-weight: bold;
                font-size: 13px;
                border: 1px solid rgba(255, 255, 255, 0.2);
                transition: all 0.4s ease;
            }

            .progress-step.active {
                background: #fff;
                color: #4b2a75;
                box-shadow: 0 0 15px rgba(255, 255, 255, 0.4);
                transform: scale(1.1);
                border-color: #fff;
            }

            /* --- 3. FORM GRID & INPUTS --- */
            .form-step {
                display: none;
                animation: fadeIn 0.4s ease-out;
                text-align: left;
                /*padding-bottom: 200px;*/
                /* Adds space inside the card so the dropdown has room to open down */
                /*margin-bottom: 20px;*/
            }

            @keyframes fadeIn {
                from {
                    opacity: 0;
                    transform: translateY(10px);
                }

                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }

            .form-grid {
                display: grid;
                grid-template-columns: 1fr 1fr;
                gap: 12px 20px;
            }

            @media (max-width: 768px) {
                .form-grid {
                    grid-template-columns: 1fr;
                    gap: 10px;
                }
            }

            .full-row {
                grid-column: span 2;
            }

            .header-title {
                font-size: 24px;
                font-weight: bold;
                margin-bottom: 10px;
                text-align: center;
                letter-spacing: 1px;
                color: #fff;
                text-transform: uppercase;
            }

            .field-label {
                font-size: 12px;
                font-weight: 500;
                margin-bottom: 5px;
                display: block;
                color: rgba(255, 255, 255, 0.9);
                margin-left: 10px;
            }

            .input-wrapper {
                position: relative;
            }

            .textbox {
                width: 100%;
                padding: 10px 15px 10px 45px;
                background: rgba(255, 255, 255, 0.12);
                border: 1px solid rgba(255, 255, 255, 0.2);
                border-radius: 50px;
                color: #fff;
                font-size: 13px;
                box-sizing: border-box;
                transition: all 0.3s ease;
            }

            .textbox:focus {
                outline: none;
                background: rgba(255, 255, 255, 0.2);
                border-color: #ff9944;
            }

            select.textbox {
                padding-left: 15px;
                appearance: none;
            }

            .input-icon {
                position: absolute;
                left: 18px;
                top: 50%;
                transform: translateY(-50%);
                color: #fff;
                font-size: 14px;
                opacity: 0.8;
            }

            /* --- 4. NAVIGATION BUTTONS --- */
            .step-navigation {
                display: flex;
                margin-top: 25px;
                gap: 15px;
                justify-content: center;
            }

            .nav-btn {
                padding: 10px 25px;
                border-radius: 50px;
                border: none;
                font-weight: bold;
                cursor: pointer;
                font-size: 13px;
                transition: all 0.3s ease;
                text-transform: uppercase;
                min-width: 130px;
            }

            .prev-btn {
                background: rgba(255, 255, 255, 0.1);
                color: #fff;
                border: 1px solid rgba(255, 255, 255, 0.2);
            }

            .next-btn,
            .signup-btn {
                background: linear-gradient(to right, #ff9944, #fc6b3f);
                color: white;
                box-shadow: 0 5px 15px rgba(252, 107, 63, 0.3);
            }

            .validation-error {
                color: #ff6b6b;
                font-size: 11px;
                margin-top: 3px;
                display: block;
                margin-left: 15px;
            }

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
        </style>
    </asp:Content>

    <asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <asp:HiddenField ID="CurrentStep" runat="server" Value="1" />

        <div class="header-title">Worker Registration</div>

        <div class="nav-container">
            <a href="User_SignUp.aspx" class="nav-link">User</a>
            <a href="Worker_SignUp.aspx" class="nav-link active">Worker</a>
        </div>

        <div class="progress-indicator">
            <div id="pStep1" class="progress-step active">1</div>
            <div id="pStep2" class="progress-step">2</div>
            <div id="pStep3" class="progress-step">3</div>
            <div id="pStep4" class="progress-step">4</div>
        </div>

        <div id="step1" class="form-step" style="display: block;">
            <h4 style="text-align: center; color: rgba(255,255,255,0.7); margin: 0 0 15px 0;">Personal Details</h4>
            <div class="form-grid">
                <div class="full-row">
                    <label class="field-label">Full Name</label>
                    <div class="input-wrapper">
                        <i class="fa-solid fa-user input-icon"></i>
                        <asp:TextBox ID="Worker_Name_TextBox" runat="server" CssClass="textbox" placeholder="Jane Doe">
                        </asp:TextBox>
                    </div>
                    <asp:RequiredFieldValidator ControlToValidate="Worker_Name_TextBox" CssClass="validation-error"
                        ErrorMessage="Full name is required." runat="server" Display="Dynamic"
                        ValidationGroup="Step1" />
                </div>
                <div class="full-row">
                    <label class="field-label">Email Address</label>
                    <div class="input-wrapper">
                        <i class="fa-solid fa-envelope input-icon"></i>
                        <asp:TextBox ID="Worker_Email_TextBox" runat="server" CssClass="textbox"
                            placeholder="email@example.com" TextMode="Email"></asp:TextBox>
                    </div>
                    <asp:RequiredFieldValidator ControlToValidate="Worker_Email_TextBox" CssClass="validation-error"
                        ErrorMessage="Email is required." runat="server" Display="Dynamic" ValidationGroup="Step1" />
                    <asp:RegularExpressionValidator ControlToValidate="Worker_Email_TextBox" CssClass="validation-error"
                        ErrorMessage="Invalid email format."
                        ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" runat="server"
                        Display="Dynamic" ValidationGroup="Step1" />
                </div>
                <div>
                    <label class="field-label">Phone Number</label>
                    <div class="input-wrapper">
                        <i class="fa-solid fa-phone input-icon"></i>
                        <asp:TextBox ID="Worker_Phone_TextBox" runat="server" CssClass="textbox no-spinners"
                            placeholder="10-digit number" TextMode="Number" MaxLength="10"></asp:TextBox>
                    </div>
                    <asp:RequiredFieldValidator ControlToValidate="Worker_Phone_TextBox" CssClass="validation-error"
                        ErrorMessage="Required." runat="server" Display="Dynamic" ValidationGroup="Step1" />
                    <asp:RegularExpressionValidator ControlToValidate="Worker_Phone_TextBox" CssClass="validation-error"
                        ErrorMessage="10 digits only." ValidationExpression="^[0-9]{10}$" runat="server"
                        Display="Dynamic" ValidationGroup="Step1" />
                </div>
                <div>
                    <label class="field-label">Age</label>
                    <div class="input-wrapper">
                        <i class="fa-solid fa-calendar-day input-icon"></i>
                        <asp:TextBox ID="Worker_Age_TextBox" runat="server" CssClass="textbox" placeholder="Min 18">
                        </asp:TextBox>
                    </div>
                    <asp:RequiredFieldValidator ControlToValidate="Worker_Age_TextBox" CssClass="validation-error"
                        ErrorMessage="Required." runat="server" Display="Dynamic" ValidationGroup="Step1" />
                    <asp:RangeValidator ControlToValidate="Worker_Age_TextBox" MinimumValue="18" MaximumValue="100"
                        Type="Integer" CssClass="validation-error" ErrorMessage="Age 18-100." runat="server"
                        Display="Dynamic" ValidationGroup="Step1" />
                </div>
            </div>
            <div class="step-navigation">
                <button type="button" class="nav-btn next-btn" onclick="nextStep(1)">Next Step</button>
            </div>
        </div>

        <div id="step2" class="form-step">
            <h4 style="text-align: center; color: rgba(255,255,255,0.7); margin: 0 0 15px 0;">Address Details</h4>
            <div class="form-grid">
                <div>
                    <label class="field-label">State</label>
                    <div class="input-wrapper">
                        <i class="fa-solid fa-map-location-dot input-icon"></i>
                        <asp:DropDownList ID="StateList" runat="server" CssClass="textbox" AutoPostBack="true"
                            OnSelectedIndexChanged="StateList_SelectedIndexChanged">
                        </asp:DropDownList>
                    </div>
                    <asp:RequiredFieldValidator ControlToValidate="StateList" InitialValue="0"
                        CssClass="validation-error" ErrorMessage="Select state." runat="server" Display="Dynamic"
                        ValidationGroup="Step2" />
                </div>

                <div>
                    <label class="field-label">City</label>
                    <div class="input-wrapper">
                        <i class="fa-solid fa-city input-icon"></i>
                        <asp:DropDownList ID="CityList" runat="server" CssClass="textbox">
                        </asp:DropDownList>
                    </div>
                    <asp:RequiredFieldValidator ControlToValidate="CityList" InitialValue="0"
                        CssClass="validation-error" ErrorMessage="Select city." runat="server" Display="Dynamic"
                        ValidationGroup="Step2" />
                </div>

                <div class="full-row">
                    <label class="field-label">Shop Address</label>
                    <div class="input-wrapper">
                        <i class="fa-solid fa-house input-icon"></i>
                        <asp:TextBox ID="Worker_Address_TextBox" runat="server" CssClass="textbox"
                            placeholder="Business Location"></asp:TextBox>
                    </div>
                    <asp:RequiredFieldValidator ControlToValidate="Worker_Address_TextBox" CssClass="validation-error"
                        ErrorMessage="Home address is required." runat="server" Display="Dynamic"
                        ValidationGroup="Step2" />
                </div>
                <div class="full-row">
                    <label class="field-label">Shop Name</label>
                    <div class="input-wrapper">
                        <i class="fa-solid fa-shop input-icon"></i>
                        <asp:TextBox ID="Worker_ShopAddress_TextBox" runat="server" CssClass="textbox"
                            placeholder="Shop Name"></asp:TextBox>
                    </div>
                    <asp:RequiredFieldValidator ControlToValidate="Worker_ShopAddress_TextBox"
                        CssClass="validation-error" ErrorMessage="Work address is required." runat="server"
                        Display="Dynamic" ValidationGroup="Step2" />
                </div>
            </div>
            <div class="step-navigation">
                <button type="button" class="nav-btn prev-btn" onclick="prevStep(2)">Back</button>
                <button type="button" class="nav-btn next-btn" onclick="nextStep(2)">Next Step</button>
            </div>
        </div>

        <div id="step3" class="form-step">
            <h4 style="text-align: center; color: rgba(255,255,255,0.7); margin: 0 0 15px 0;">Service Info</h4>
            <div class="form-grid">
                <div>
                    <label class="field-label">Service Type</label>
                    <asp:DropDownList ID="Worker_ServiceType_DropDown" runat="server" CssClass="textbox"
                        AutoPostBack="true" OnSelectedIndexChanged="Worker_ServiceType_DropDown_SelectedIndexChanged">
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ControlToValidate="Worker_ServiceType_DropDown" InitialValue=""
                        CssClass="validation-error" ErrorMessage="Select Service." runat="server" Display="Dynamic"
                        ValidationGroup="Step3" />
                </div>
                <div>
                    <label class="field-label">Equipment Status</label>
                    <asp:DropDownList ID="Worker_Equipment_DropDown" runat="server" CssClass="textbox">
                    </asp:DropDownList>
                </div>
                <div>
                    <label class="field-label">Experience (Years)</label>
                    <asp:TextBox ID="Worker_Experience_TextBox" runat="server" CssClass="textbox" placeholder="Years">
                    </asp:TextBox>
                    <asp:RequiredFieldValidator ControlToValidate="Worker_Experience_TextBox"
                        CssClass="validation-error" ErrorMessage="Required." runat="server" Display="Dynamic"
                        ValidationGroup="Step3" />
                    <asp:CompareValidator ControlToValidate="Worker_Experience_TextBox" Operator="DataTypeCheck"
                        Type="Integer" CssClass="validation-error" ErrorMessage="Numbers only." runat="server"
                        Display="Dynamic" ValidationGroup="Step3" />
                </div>
                <div>
                    <label class="field-label">Base Price (₹)</label>
                    <div class="input-wrapper">
                        <i class="fa-solid fa-indian-rupee-sign input-icon"></i>
                        <asp:TextBox ID="Worker_MinimumPrice_TextBox" runat="server" CssClass="textbox"
                            placeholder="Starting rate"></asp:TextBox>
                    </div>
                    <asp:RequiredFieldValidator ControlToValidate="Worker_MinimumPrice_TextBox"
                        CssClass="validation-error" ErrorMessage="Required." runat="server" Display="Dynamic"
                        ValidationGroup="Step3" />
                    <asp:CompareValidator ControlToValidate="Worker_MinimumPrice_TextBox" Operator="DataTypeCheck"
                        Type="Integer" CssClass="validation-error" ErrorMessage="Numbers only." runat="server"
                        Display="Dynamic" ValidationGroup="Step3" />
                </div>
            </div>
            <div class="step-navigation">
                <button type="button" class="nav-btn prev-btn" onclick="prevStep(3)">Back</button>
                <button type="button" class="nav-btn next-btn" onclick="nextStep(3)">Next Step</button>
            </div>
        </div>

        <div id="step4" class="form-step">
            <h4 style="text-align: center; color: rgba(255,255,255,0.7); margin: 0 0 15px 0;">Account Security</h4>
            <div class="form-grid">
                <div class="full-row">
                    <label class="field-label">Password</label>
                    <div class="input-wrapper">
                        <i class="fa-solid fa-lock input-icon"></i>
                        <asp:TextBox ID="Worker_Password_TextBox" runat="server" CssClass="textbox" TextMode="Password"
                            placeholder="Password"></asp:TextBox>
                        <i id="togglePwd" class="fa-solid fa-eye pwd-toggle"
                            style="position: absolute; right: 15px; top: 50%; transform: translateY(-50%); cursor: pointer; color: white; opacity: 0.6;"></i>

                    </div>
                    <asp:RequiredFieldValidator ControlToValidate="Worker_Password_TextBox" CssClass="validation-error"
                        ErrorMessage="Password is required." runat="server" Display="Dynamic" ValidationGroup="Step4" />
                </div>
                <div class="full-row">
                    <label class="field-label">Confirm Password</label>
                    <div class="input-wrapper">
                        <i class="fa-solid fa-shield-halved input-icon"></i>
                        <asp:TextBox ID="Worker_Confirm_Password_TextBox" runat="server" CssClass="textbox"
                            TextMode="Password" placeholder="Confirm Password"></asp:TextBox>
                        <i id="toggleCPwd" class="fa-solid fa-eye pwd-toggle"
                            style="position: absolute; right: 15px; top: 50%; transform: translateY(-50%); cursor: pointer; color: white; opacity: 0.6;"></i>

                    </div>
                    <asp:RequiredFieldValidator ControlToValidate="Worker_Confirm_Password_TextBox"
                        CssClass="validation-error" ErrorMessage="Confirm password is required." runat="server"
                        Display="Dynamic" ValidationGroup="Step4" />
                    <asp:CompareValidator ControlToValidate="Worker_Confirm_Password_TextBox"
                        ControlToCompare="Worker_Password_TextBox" CssClass="validation-error"
                        ErrorMessage="Passwords do not match." runat="server" Display="Dynamic"
                        ValidationGroup="Step4" />
                </div>
                <div class="full-row">
                    <asp:Label ID="ErrorLabel" runat="server" CssClass="validation-error"></asp:Label>
                </div>
            </div>
            <div class="step-navigation">
                <button type="button" class="nav-btn prev-btn" onclick="prevStep(4)">Back</button>
                <asp:Button ID="Worker_Signup_Button" runat="server" CssClass="nav-btn signup-btn" Text="Complete"
                    OnClick="Worker_Signup_Button_Click" ValidationGroup="Step4" />
            </div>
        </div>

        <script>
            function showStep(step) {
                document.getElementById('<%= CurrentStep.ClientID %>').value = step;
                document.querySelectorAll('.form-step').forEach(s => s.style.display = 'none');
                const targetStep = document.getElementById('step' + step);
                if (targetStep) targetStep.style.display = 'block';

                document.querySelectorAll('.progress-step').forEach((el, index) => {
                    if (index + 1 <= step) el.classList.add('active');
                    else el.classList.remove('active');
                });
            }

            function nextStep(current) {
                if (typeof (Page_ClientValidate) == 'function') {
                    // Validate only the current step's group
                    if (!Page_ClientValidate('Step' + current)) return false;
                }
                showStep(current + 1);
            }

            function prevStep(current) { showStep(current - 1); }

            window.onload = function () {
                const savedStep = parseInt(document.getElementById('<%= CurrentStep.ClientID %>').value);
                if (savedStep > 1) showStep(savedStep);
            };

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
            setupToggle('togglePwd', '<%= Worker_Password_TextBox.ClientID %>');
            setupToggle('toggleCPwd', '<%= Worker_Confirm_Password_TextBox.ClientID %>');
        </script>
    </asp:Content>