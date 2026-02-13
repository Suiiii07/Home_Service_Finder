<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage/AdminMaster.Master" AutoEventWireup="true" CodeBehind="Equipment.aspx.cs" Inherits="HomeServiceFinder.Pages.New_Admin.Equipment" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <h2 style="margin-bottom: 20px;">Add Equipment</h2>

    <div class="profile-card">
        <div class="profile-grid">

            <div class="section-title full-width">
                Equipment Information
            </div>

            <div class="profile-item">
                <label>Service</label>
                <asp:DropDownList ID="ddlService" runat="server" CssClass="profile-value">
                    <asp:ListItem Text="Select Service" Value="" />
                </asp:DropDownList>
            </div>

            <div class="profile-item">
                <label>Equipment Name</label>
                <asp:TextBox ID="txtEquipmentName" runat="server" CssClass="profile-value" />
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
            <asp:Button ID="btnAddEquipment"
                runat="server"
                Text="Add Equipment"
                CssClass="btn btn-edit"
                OnClick="btnAddEquipment_Click" />
        </div>
    </div>

</asp:Content>
