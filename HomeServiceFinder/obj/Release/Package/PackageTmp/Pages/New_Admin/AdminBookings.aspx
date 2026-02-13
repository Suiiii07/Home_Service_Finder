<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminBookings.aspx.cs"
    Inherits="HomeServiceFinder.Pages.New_Admin.AdminBookings" MasterPageFile="~/MasterPage/AdminMaster.Master" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

        <!-- PAGE TITLE -->
        <h2 style="margin-bottom: 20px;">Bookings</h2>

        <!-- STATS -->
        <div class="stats">
            <div class="stat-card">
                <h3>Total Bookings</h3>
                <h2>
                    <asp:Label ID="lblTotalBookings" runat="server" Text="0"></asp:Label>
                </h2>
            </div>

            <div class="stat-card">
                <h3>Today’s Bookings</h3>
                <h2>
                    <asp:Label ID="lblTodayBookings" runat="server" Text="0"></asp:Label>
                </h2>
            </div>
        </div>

        <h3>Booking List</h3>
        <!-- TABLE -->
        <div class="filter-tabs">

            <asp:Button ID="btnAll" runat="server" Text="All" OnClick="btnAll_Click" CssClass="filter-btn" />

            <asp:Button ID="btnPending" runat="server" Text="Pending" OnClick="btnPending_Click"
                CssClass="filter-btn" />

            <asp:Button ID="btnAccepted" runat="server" Text="Accepted" OnClick="btnAccepted_Click"
                CssClass="filter-btn" />

            <asp:Button ID="btnCompleted" runat="server" Text="Completed" OnClick="btnCompleted_Click"
                CssClass="filter-btn" />

            <asp:Button ID="btnUserDecline" runat="server" Text="Cancelled" OnClick="btnUserDecline_Click"
                CssClass="filter-btn" />

            <asp:Button ID="btnWorkerDecline" runat="server" Text="Declined" OnClick="btnWorkerDecline_Click"
                CssClass="filter-btn" />

        </div>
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
            <asp:Button Text="➕ Book Service" CssClass="btn btn-edit" ID="btnBooking" runat="server"
                OnClick="btnBooking_Click" />
        </div>

        <!-- TABLE -->
        <div class="table-box">
            <asp:GridView ID="BookingGrid" runat="server" CssClass="admin-table" DataKeyNames="Booking_ID"
                EmptyDataText="No Data Found" AllowPaging="true" PageSize="10" AutoGenerateColumns="false"
                OnRowCommand="UserGrid_RowCommand" OnPageIndexChanging="UserGrid_PageIndexChanging">

                <Columns>

                    <asp:TemplateField HeaderText="User ">
                        <ItemTemplate>
                            <%# Eval("User_Name") %>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Woker ">
                        <ItemTemplate>
                            <%# Eval("Worker_Name") %>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Booking Time">
                        <ItemTemplate>
                            <%# Eval("Booking_DateTime") %>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Rating">
                        <ItemTemplate>
                            <%# Eval("Booking_Rating")==DBNull.Value || Eval("Booking_Rating")==null ? "-" :
                                Eval("Booking_Rating")%>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Service">
                        <ItemTemplate>
                            <%# Eval("Service_Name") %>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <span class='<%# GetStatusClass(Eval("Booking_Status").ToString()) %>'>
                                <%# Eval("Booking_Status") %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>


                    <asp:TemplateField HeaderText="Action">
                        <ItemTemplate>
                            <div class="action-buttons">
                                <asp:Button ID="btnView" runat="server" Text="View" CssClass="btn btn-view"
                                    CommandName="ViewUser" CommandArgument='<%# Eval("Booking_ID") %>'
                                    CausesValidation="false" />



                            </div>
                        </ItemTemplate>
                    </asp:TemplateField>

                </Columns>

            </asp:GridView>

        </div>


    </asp:Content>