<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage/AdminMaster.Master" AutoEventWireup="true"
    CodeBehind="Services.aspx.cs" Inherits="HomeServiceFinder.Pages.New_Admin.Services" %>
    <asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

        <style>
            .modal-bg {
                position: fixed;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                background: rgba(0, 0, 0, 0.6);
                z-index: 9999;
            }

            .modal-box {
                background: #fff;
                width: 400px;
                padding: 20px;
                border-radius: 6px;
                margin: 120px auto;
            }
        </style>

        <h2 style="margin-bottom:20px;">Services</h2>

        <div class="stat-card">
            <h3>Total Services</h3>
            <h2>
                <asp:Label ID="lblTotalProviders" runat="server" Text="0"></asp:Label>
            </h2>
        </div>
        <br />
        <style>
            .action-header {
                margin-top: 10px;
                float: right;
                margin-bottom: 10px;
            }

            @media (max-width: 768px) {
                .action-header {
                    float: none;
                    display: block;
                    margin-bottom: 20px;
                    clear: both;
                }
            }
        </style>
        <div class="action-header">
            <asp:Button Text="➕ Add Service" CssClass="btn btn-edit" runat="server" OnClick="btnAddWorker_Click" />

            <asp:Button Text="➕ Add Equipment" CssClass="btn btn-edit" runat="server" OnClick="btnAddEquipment_Click" />
        </div>

        <!-- SERVICES GRID -->
        <asp:GridView ID="UserGrid" runat="server" CssClass="admin-table" DataKeyNames="Service_ID"
            AutoGenerateColumns="false" AllowPaging="true" PageSize="10" OnRowCommand="UserGrid_RowCommand"
            OnPageIndexChanging="UserGrid_PageIndexChanging">

            <Columns>
                <asp:TemplateField HeaderText="No">
                    <ItemTemplate>
                        <%# Container.DataItemIndex + 1 %>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:BoundField DataField="Service_Name" HeaderText="Service Name" />

                <asp:TemplateField HeaderText="View Equipment">
                    <ItemTemplate>
                        <asp:Button Text="View" CssClass="btn btn-edit" runat="server" CommandName="ViewEquipment"
                            CommandArgument='<%# Eval("Service_ID") %>' />
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Action">
                    <ItemTemplate>
                        <asp:Button Text="Edit" CssClass="btn btn-view" runat="server" CommandName="EditService"
                            CommandArgument='<%# Eval("Service_ID") %>' />
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>

        <!-- EDIT SERVICE MODAL -->
        <div id="editModal" class="modal-bg" style="display:none;">
            <div class="modal-box">
                <h3>Edit Service</h3>

                <asp:HiddenField ID="hfServiceID" runat="server" />

                <label>Service Name</label>
                <asp:TextBox ID="txtServiceName" runat="server" CssClass="input" />

                <div style="text-align:right;margin-top:15px;">
                    <asp:Button Text="Update" CssClass="btn btn-edit" runat="server" OnClick="btnUpdateService_Click" />
                    <button type="button" class="btn btn-view" onclick="closeModal()">Cancel</button>
                </div>
            </div>
        </div>

        <!-- EQUIPMENT MODAL -->
        <div id="equipmentModal" class="modal-bg" style="display:none;">
            <div class="modal-box" style="width:600px;">

                <h3>Equipment List</h3>

                <asp:HiddenField ID="hfEquipID" runat="server" />

                <asp:GridView ID="gvEquipment" runat="server" CssClass="admin-table" DataKeyNames="Equipment_ID"
                    AutoGenerateColumns="false" EmptyDataText="No Equipment Found"
                    OnRowCommand="gvEquipment_RowCommand">

                    <Columns>
                        <asp:TemplateField HeaderText="No">
                            <ItemTemplate>
                                <%# Container.DataItemIndex + 1 %>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:BoundField DataField="Equipment_Name" HeaderText="Equipment Name" />

                        <asp:TemplateField HeaderText="Action">
                            <ItemTemplate>
                                <asp:Button Text="Edit" CssClass="btn btn-view" runat="server"
                                    CommandName="EditEquipment" CommandArgument='<%# Eval("Equipment_ID") %>' />
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>

                <label>Edit Equipment</label>
                <asp:TextBox ID="txtEquipmentName" runat="server" CssClass="input" />

                <div style="text-align:right;margin-top:10px;">
                    <asp:Button Text="Update Equipment" CssClass="btn btn-edit" runat="server"
                        OnClick="btnUpdateEquipment_Click" />
                    <button type="button" class="btn btn-view" onclick="closeEquipmentModal()">Close</button>
                </div>
            </div>
        </div>

        <script>
            function openModal() {
                document.getElementById("editModal").style.display = "block";
            }
            function closeModal() {
                document.getElementById("editModal").style.display = "none";
            }
            function openEquipmentModal() {
                document.getElementById("equipmentModal").style.display = "block";
            }
            function closeEquipmentModal() {
                document.getElementById("equipmentModal").style.display = "none";
            }
        </script>

    </asp:Content>