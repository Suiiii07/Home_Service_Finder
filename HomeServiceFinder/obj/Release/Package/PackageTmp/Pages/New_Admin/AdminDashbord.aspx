<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminDashbord.aspx.cs"
    Inherits="HomeServiceFinder.Pages.New_Admin.AdminDashbord" MasterPageFile="~/MasterPage/AdminMaster.Master" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <!-- STATS -->
    <div class="stats">
        <div class="stat-card" onclick="user()">
            <h3>Total Users</h3>
            <h2>
                <asp:Label ID="lblUserCount" runat="server"></asp:Label>
            </h2>
        </div>

        <div class="stat-card" onclick="worker()">
            <h3>Service Providers</h3>
            <h2>
                <asp:Label ID="lblWorkerCount" runat="server"></asp:Label>
            </h2>
        </div>

        <div class="stat-card" onclick="booking()">
            <h3>Today's Bookings</h3>
            <h2>
                <asp:Label ID="lblTodayBookingCount" runat="server"></asp:Label>
            </h2>
        </div>

        <div class="stat-card" onclick="booking()">
            <h3>Total Bookings</h3>
            <h2>
                <asp:Label ID="lblTotalBookingCount" runat="server"></asp:Label>
            </h2>
        </div>
    </div>

    <!-- CHARTS -->
    <div class="charts">
        <div class="chart-box">
            <h4>Bookings by Service</h4>
            <canvas id="serviceChart"></canvas>
        </div>

        <div class="chart-box">
            <h4>Monthly Bookings</h4>
            <canvas id="bookingChart"></canvas>
        </div>
    </div>
    <asp:HiddenField ID="hfServiceLabels" runat="server" />
    <asp:HiddenField ID="hfServiceData" runat="server" />

    <asp:HiddenField ID="hfMonthLabels" runat="server" />
    <asp:HiddenField ID="hfMonthData" runat="server" />

    <!-- CHART JS -->
    <script>
        function user() {
            window.location.href = "User.aspx";
        }
        function worker() {
            window.location.href = "ServiceProvider.aspx";
        }
        function booking() {
            window.location.href = "AdminBookings.aspx";
        }
    </script>

    <script>
        var serviceLabelsField = document.getElementById('<%= hfServiceLabels.ClientID %>');
        var serviceDataField = document.getElementById('<%= hfServiceData.ClientID %>');

        if (serviceLabelsField.value && serviceDataField.value) {

            var serviceLabels = JSON.parse(serviceLabelsField.value);
            var serviceData = JSON.parse(serviceDataField.value);

            new Chart(document.getElementById("serviceChart"), {
                type: "line",
                data: {
                    labels: serviceLabels,
                    datasets: [{
                        label: "Bookings",
                        data: serviceData,
                        borderColor: "#FDA12B",
                        backgroundColor: "rgba(253,161,43,0.2)",
                        borderWidth: 3,
                        tension: 0.4,
                        fill: true
                    }]
                },
                options: { scales: { y: { beginAtZero: true } } }
            });
        }
    </script>

    <script>
        var monthLabelsField = document.getElementById('<%= hfMonthLabels.ClientID %>');
        var monthDataField = document.getElementById('<%= hfMonthData.ClientID %>');

        if (monthLabelsField.value && monthDataField.value) {

            var monthLabels = JSON.parse(monthLabelsField.value);
            var monthData = JSON.parse(monthDataField.value);

            new Chart(document.getElementById("bookingChart"), {
                type: "line",
                data: {
                    labels: monthLabels,
                    datasets: [{
                        label: "Total Bookings",
                        data: monthData,
                        borderColor: "#182333",
                        backgroundColor: "rgba(24,35,51,0.15)",
                        borderWidth: 3,
                        tension: 0.4,
                        fill: true
                    }]
                },
                options: { scales: { y: { beginAtZero: true } } }
            });
        }
    </script>


</asp:Content>