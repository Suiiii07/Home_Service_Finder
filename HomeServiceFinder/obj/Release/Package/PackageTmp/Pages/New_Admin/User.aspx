<%@ Page Language="C#"
    MasterPageFile="~/MasterPage/AdminMaster.Master"
    AutoEventWireup="true"
    CodeBehind="User.aspx.cs"
    Inherits="HomeServiceFinder.Pages.New_Admin.User" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <!-- PAGE TITLE -->
    <h2 style="margin-bottom: 20px;">Users Management</h2>

    <!-- USER COUNT -->
    <div class="stat-card">
        <h3>Total Users</h3>
        <h2>
            <asp:Label ID="lblUserCount" runat="server" Text="0"></asp:Label>
        </h2>
    </div>

    <!-- USER TABLE -->
    <div class="table-box">
        <h3>User List</h3>
        <br />

        <asp:GridView
            ID="UserGrid"
            runat="server"
            CssClass="admin-table"
            DataKeyNames="User_ID"
            EmptyDataText="No Data Found"
            AllowPaging="true"
            PageSize="10"
            AutoGenerateColumns="false"
            OnRowCommand="UserGrid_RowCommand"
            OnPageIndexChanging="UserGrid_PageIndexChanging">

            <Columns>

                <asp:TemplateField HeaderText="Name">
                    <ItemTemplate>
                        <%# Eval("User_Name") == DBNull.Value ? "" : Eval("User_Name") %>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Email">
                    <ItemTemplate>
                        <%# Eval("User_EmailID") == DBNull.Value ? "" : Eval("User_EmailID") %>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Address">
                    <ItemTemplate>
                        <%# Eval("User_Address") == DBNull.Value ? "" : Eval("User_Address") %>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="State">
                    <ItemTemplate>
                        <%# Eval("State_Name") == DBNull.Value ? "" : Eval("State_Name") %>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="City">
                    <ItemTemplate>
                        <%# Eval("City_Name") == DBNull.Value ? "" : Eval("City_Name") %>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Contact No.">
                    <ItemTemplate>
                        <%# Eval("User_ContactNo") == DBNull.Value ? "" : Eval("User_ContactNo") %>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Created Date">
                    <ItemTemplate>
                        <%# Eval("Created_DateTime") == DBNull.Value 
                ? "" 
                : Eval("Created_DateTime", "{0:dd-MM-yyyy hh:mm tt}") %>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Modified Date">
                    <ItemTemplate>
                        <%# Eval("Modified_DateTime") == DBNull.Value 
                ? "" 
                : Eval("Modified_DateTime", "{0:dd-MM-yyyy hh:mm tt}") %>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Action">
                    <ItemTemplate>
                        <asp:Button
                            ID="btnEdit"
                            runat="server"
                            Text="View"
                            CssClass="btn btn-view"
                            CommandName="EditUser"
                            CommandArgument='<%# Eval("User_ID") %>'
                            CausesValidation="false" />

                        <asp:Button
                            ID="btnRemove"
                            runat="server"
                            Text="Remove"
                            CssClass="btn btn-delete"
                            CommandName="Remove"
                            CommandArgument='<%# Eval("User_ID") %>'
                            CausesValidation="false"
                            OnClientClick="return confirmAction(this, 'Remove');" />
                    </ItemTemplate>
                </asp:TemplateField>

            </Columns>


        </asp:GridView>

    </div>
    <script>
        function confirmAction(button, actionType) {
            if (button.dataset.confirmed === "true") {
                return true;
            }

            let titleText = actionType === 'Remove' ? 'Remove User?' : 'Confirm Action';
            let confirmColor = '#dc3545';
            let btnText = 'Yes, Remove!';

            Swal.fire({
                title: titleText,
                text: "Are you sure you want to remove this user?",
                icon: 'warning',
                showCancelButton: true,
                confirmButtonColor: confirmColor,
                cancelButtonColor: '#6c757d',
                confirmButtonText: btnText,
                cancelButtonText: 'No, cancel',
                reverseButtons: true,
                allowOutsideClick: () => !Swal.isLoading()
            }).then((result) => {
                if (result.isConfirmed) {

                    Swal.fire({
                        title: 'Processing...',
                        text: 'Please wait...',
                        allowOutsideClick: false,
                        allowEscapeKey: false,
                        showConfirmButton: false,
                        didOpen: () => {
                            Swal.showLoading();
                        }
                    });

                    button.dataset.confirmed = "true";
                    button.click();
                }
            });

            return false;
        }
    </script>

    <script>
        function showDeleteSuccess() {
            Swal.fire({
                icon: 'success',
                title: 'Deleted!',
                text: 'User has been deleted successfully.',
                confirmButtonColor: '#198754'
            });
        }
    </script>


</asp:Content>