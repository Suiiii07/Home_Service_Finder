<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage/AdminMaster.Master"
    AutoEventWireup="true" CodeBehind="AddService.aspx.cs"
    Inherits="HomeServiceFinder.Pages.New_Admin.AddService" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <h2 style="margin-bottom: 20px;">Add Service</h2>

    <div class="profile-card">
        <div class="profile-grid">

            <div class="section-title full-width">
                Service Information
            </div>

            <div class="profile-item">
                <label>Service Name</label>
                <asp:TextBox ID="txtServiceName" runat="server" CssClass="profile-value" />
            </div>

            <div class="profile-item">
                <label>Service Image</label>
                <asp:FileUpload ID="fuServicePhoto" runat="server" />
            </div>

            <div class="profile-item full-width">
                <asp:RequiredFieldValidator
                    ID="rfvPhoto"
                    runat="server"
                    ControlToValidate="fuServicePhoto"
                    ErrorMessage="Please select a photo"
                    CssClass="error"
                    Display="Dynamic" />
            </div>

            <div class="profile-item full-width">
                <asp:Label ID="lblMsg" runat="server" CssClass="error" />
            </div>

        </div>

        <div style="text-align: center; margin-top: 20px;">
            <asp:Button
                ID="btnBack"
                runat="server"
                Text="← Back"
                CssClass="btn btn-view"
                OnClientClick="history.back(); return false;" />

            <asp:Button
                ID="btnAddService"
                runat="server"
                Text="Add Service"
                CssClass="btn btn-edit"
                OnClick="btnAddService_Click" />
        </div>

    </div>

</asp:Content>
