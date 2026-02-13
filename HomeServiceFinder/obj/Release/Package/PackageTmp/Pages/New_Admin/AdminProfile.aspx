<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage/AdminMaster.Master" AutoEventWireup="true" CodeBehind="AdminProfile.aspx.cs" Inherits="HomeServiceFinder.Pages.New_Admin.WebForm2" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <style>
        .page-title {
            font-size: 28px;
            font-weight: 700;
            margin-bottom: 25px;
        }

        .admin-layout {
            display: grid;
            grid-template-columns: 280px 1fr;
            gap: 25px;
        }

        .card {
            background: #ffffff;
            border-radius: 14px;
            padding: 22px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.06);
        }

        .profile-summary {
            text-align: center;
        }

            .profile-summary img {
                width: 90px;
                height: 90px;
                border-radius: 50%;
                border: 3px solid #e5e7eb;
                margin-bottom: 12px;
            }

            .profile-summary h3 {
                margin: 10px 0 4px;
            }

            .profile-summary span {
                font-size: 13px;
                color: #6b7280;
            }

        .section-title {
            font-size: 18px;
            font-weight: 600;
            margin-bottom: 15px;
            border-bottom: 1px solid #e5e7eb;
            padding-bottom: 8px;
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 15px;
        }

        label {
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 4px;
            display: block;
        }

        .input {
            width: 100%;
            padding: 10px 12px;
            border-radius: 8px;
            border: 1px solid #d1d5db;
            font-size: 14px;
        }

        .full {
            grid-column: span 2;
        }

        .btn-primary {
            padding: 10px 18px;
            background: #2563eb;
            color: white;
            border: none;
            border-radius: 8px;
            font-weight: 600;
            cursor: pointer;
        }

        .btn-warning {
            padding: 10px 18px;
            background: #f59e0b;
            color: white;
            border: none;
            border-radius: 8px;
            font-weight: 600;
            cursor: pointer;
        }

        .settings-toggle {
            display: flex;
            align-items: center;
            gap: 10px;
            margin: 12px 0;
            font-size: 14px;
        }
    </style>

    <h2 class="page-title">Admin Profile</h2>

    <div class="admin-layout">

        <!-- LEFT PROFILE SUMMARY -->
        <div class="card profile-summary">
            <img src="../../Assets/admin.png" />
            <h3>
                <asp:Label ID="lblAdminName" runat="server" Text="Admin Name" />
            </h3>


            <hr style="margin: 18px 0;" />

            <p style="font-size: 13px; color: #6b7280;">
                Last Login<br />
                <strong>
                    <asp:Label ID="lblLastLogin" runat="server" />
                </strong>
            </p>
        </div>


        <!-- RIGHT CONTENT -->
        <div class="card">

            <!-- PROFILE DETAILS -->
            <div class="section-title">Profile Information</div>

            <div class="form-grid">
                <div>
                    <label>Full Name</label>
                    <asp:TextBox ID="txtFullName" runat="server" CssClass="input" />
                </div>

                <div>
                    <label>Email</label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="input" TextMode="Email" />
                </div>

                <div>
                    <label>Phone</label>
                    <asp:TextBox ID="txtPhone" runat="server" CssClass="input" />
                </div>

                <div class="full">
                    <label>Address</label>
                    <asp:TextBox ID="txtAddress" runat="server" CssClass="input"
                        TextMode="MultiLine" Rows="3" />
                </div>
                <div class="full">
                    <asp:Button ID="btnSaveProfile" runat="server"
                        Text="Save Profile"
                        CssClass="btn-primary"
                        OnClick="btnSaveProfile_Click" />
                </div>

            </div>


            

        </div>

    </div>

</asp:Content>
