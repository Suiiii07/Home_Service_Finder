<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="user_booking.aspx.cs" Inherits="HomeServiceFinder.Pages.User.user_booking" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml" lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <title>Apex - Appointment History</title>
    <meta content="width=device-width, initial-scale=1.0" name="viewport" />
    <meta content="" name="keywords" />
    <meta content="" name="description" />

    <link href="img/favicon.ico" rel="icon" />

    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500&family=Poppins:wght@600;700&display=swap" rel="stylesheet" />

    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.10.0/css/all.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.4.1/font/bootstrap-icons.css" rel="stylesheet" />

    <link href="lib/animate/animate.min.css" rel="stylesheet" />
    <link href="lib/owlcarousel/assets/owl.carousel.min.css" rel="stylesheet" />

    <link href="css/bootstrap.min.css" rel="stylesheet" />

    <link href="css/style.css" rel="stylesheet" />

    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.css">

    <style>
        .history-card {
            border: 1px solid #eee;
            box-shadow: 0 0.125rem 0.25rem rgba(0, 0, 0, 0.075);
            transition: 0.3s;
            background-color: #fff;
        }

            .history-card:hover {
                box-shadow: 0 0.5rem 1rem rgba(0, 0, 0, 0.15);
            }

        .status-badge {
            font-size: 0.85rem;
            padding: 5px 10px;
            border-radius: 20px;
            font-weight: 500;
        }

        .status-completed {
            background-color: #d4edda;
            color: #155724;
        }

        .status-cancelled {
            background-color: #f8d7da;
            color: #721c24;
        }

        .status-pending {
            background-color: #fff3cd;
            color: #856404;
        }

        .status-accepted {
            background-color: #d1ecf1;
            color: #0c5460;
        }

        .status-declined {
            background-color: #f8d7da;
            color: #721c24;
        }


        .loader-overlay {
            display: none;
            position: fixed;
            z-index: 9999;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(255,255,255,0.7);
            justify-content: center;
            align-items: center;
        }

        .star {
            font-size: 22px;
            color: #ccc;
            cursor: pointer;
            text-decoration: none;
        }

            .star.filled {
                color: #ffc107;
            }

            .star:hover {
                color: #ff9800;
            }

            .star.disabled {
                cursor: not-allowed;
                opacity: 0.6;
            }

                .star.disabled:hover {
                    color: #ccc;
                }
    </style>


</head>
<body>
    <form id="form1" runat="server">

        <div id="spinner" class="show bg-white position-fixed translate-middle w-100 vh-100 top-50 start-50 d-flex align-items-center justify-content-center">
            <div class="spinner-grow text-primary" role="status"></div>
        </div>
        <div class="container-fluid bg-light p-0">
            <div class="row gx-0 d-none d-lg-flex">
                <div class="col-lg-7 px-5 text-start">
                    <div class="h-100 d-inline-flex align-items-center border-start border-end px-3">
                        <small class="fa fa-phone-alt me-2"></small>
                        <small>999*****99</small>
                    </div>
                    <div class="h-100 d-inline-flex align-items-center border-end px-3">
                        <small class="far fa-envelope-open me-2"></small>
                        <small>homeservicefinder999@gmail.com</small>
                    </div>
                    <div class="h-100 d-inline-flex align-items-center border-end px-3">
                        <small class="far fa-clock me-2"></small>
                        <small>Mon - Fri : 09 AM - 09 PM</small>
                    </div>
                </div>
            </div>
        </div>

        <nav class="navbar navbar-expand-lg bg-white navbar-light sticky-top px-4 px-lg-5 py-lg-0">
            <a href="index.aspx" class="navbar-brand d-flex align-items-center">
                <h1 class="m-0"><i class="fa fa-building text-primary me-3"></i>APEX</h1>
            </a>
            <button type="button" class="navbar-toggler" data-bs-toggle="collapse" data-bs-target="#navbarCollapse">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarCollapse">
                <div class="navbar-nav ms-auto py-3 py-lg-0">
                    <a href="user_dashboard.aspx" class="nav-item nav-link">Home</a>
                    <a href="service.aspx" class="nav-item nav-link">Our Services</a>
                    <a href="service_provider.aspx" class="nav-item nav-link">Services Proveder</a>
                    <a href="profile.aspx" class="nav-item nav-link">Profile</a>
                    <a href="service_provider.aspx" class="nav-item nav-link">Book Now</a>
                    <a href="user_booking.aspx" class="nav-item nav-link active">Booking History</a>
                    <a href="about_us.aspx" class="nav-item nav-link">About Us</a>
                    <asp:LinkButton
                        ID="btnLogout"
                        runat="server"
                        CssClass="nav-item nav-link text-danger"
                        OnClick="btnLogout_Click"
                        OnClientClick="return confirmLogout(this);">
    <i class="bi bi-box-arrow-right me-1"></i> Logout
                    </asp:LinkButton>

                </div>
            </div>
        </nav>
        <div class="container-fluid page-header py-5 mb-5 wow fadeIn" data-wow-delay="0.1s">
            <div class="container text-center py-5">
                <h1 class="display-4 text-white animated slideInDown mb-4">Booking History</h1>
            </div>
        </div>
        <div class="container-xxl py-5">
            <div class="container">
                <div class="row g-5">
                    <div class="col-12 wow fadeInUp" data-wow-delay="0.1s">
                        <div class="border-start border-5 border-primary ps-4 mb-5">
                            <h6 class="text-body text-uppercase mb-2">Past & Current Bookings</h6>
                            <h1 class="display-6 mb-0">Your Appointment History</h1>
                        </div>

                        <div class="history-card rounded p-4">
                            <div class="table-responsive">
                                <table class="table table-hover align-middle">
                                    <thead class="table-dark">
                                        <tr>
                                            <th scope="col">Provider Name</th>
                                            <th scope="col">Service Name</th>
                                            <th scope="col">Date & Time</th>
                                            <th scope="col">Status</th>
                                            <th scope="col">Action</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <asp:Repeater ID="rptBookings" runat="server"
                                            OnItemDataBound="rptBookings_ItemDataBound">

                                            <ItemTemplate>
                                                <tr>
                                                    <td>
                                                        <strong><%# Eval("Worker_Name") %></strong>
                                                        <div class="text-muted small">
                                                            Booking ID: BK-<%# Eval("Booking_ID") %>
                                                        </div>


                                                    </td>

                                                    <td>
                                                        <div class="d-flex align-items-center">
                                                            <div class="btn-square bg-light rounded-circle me-2">
                                                                <i class="fa fa-tools text-primary"></i>
                                                            </div>
                                                            <span>Service: <%# Eval("Service_Name") %></span>
                                                        </div>
                                                    </td>

                                                    <td>
                                                        <%# Convert.ToDateTime(Eval("Visiting_DateTime")).ToString("dd MMM yyyy") %>,
                                    <%# Eval("Time_Slot") %>
                                                    </td>


                                                    <td>
                                                        <span class='status-badge <%# Eval("StatusClass") %>'>
                                                            <%# Eval("Booking_Status") %>
                                                        </span>
                                                    </td>
                                                    <td>
                                                        <asp:Panel runat="server" Visible='<%# Convert.ToBoolean(Eval("ShowRating")) %>'>
                                                            <div class="rating-stars">
                                                                <asp:Repeater ID="rptStars" runat="server">
                                                                    <ItemTemplate>
                                                                        <asp:LinkButton
                                                                            ID="lnkStar"
                                                                            runat="server"
                                                                            CssClass="star"
                                                                            CommandName="Rate"
                                                                            OnCommand="Rate_Command">
                                    ★
                                                                        </asp:LinkButton>

                                                                    </ItemTemplate>
                                                                </asp:Repeater>


                                                            </div>
                                                        </asp:Panel>


                                                        <asp:Panel runat="server" Visible='<%# Convert.ToBoolean(Eval("ShowAction")) %>'>
                                                            <asp:Button
                                                                ID="btnAction"
                                                                runat="server"
                                                                Text='<%# Eval("ActionText") %>'
                                                                CssClass='<%# Eval("ActionClass") %>'
                                                                CommandArgument='<%# Eval("Booking_ID") %>'
                                                                OnCommand="btnAction_Command"
                                                                OnClientClick="return confirmCancel(this);" />
                                                        </asp:Panel>



                                                    </td>

                                                </tr>
                                            </ItemTemplate>
                                        </asp:Repeater>
                                        <asp:Label ID="lblMessage" runat="server"></asp:Label>
                                        <asp:Label ID="lblMessage2" runat="server"></asp:Label>
                                    </tbody>

                                </table>

                                <div class="d-flex justify-content-between align-items-center mt-3">

                                    <asp:Button
                                        ID="btnPrev"
                                        runat="server"
                                        Text="Previous"
                                        CssClass="btn btn-outline-primary"
                                        OnClick="btnPrev_Click" />

                                    <asp:Label
                                        ID="lblPageInfo"
                                        runat="server"
                                        CssClass="fw-bold" />

                                    <asp:Button
                                        ID="btnNext"
                                        runat="server"
                                        Text="Next"
                                        CssClass="btn btn-outline-primary"
                                        OnClick="btnNext_Click" />

                                </div>

                            </div>

                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="container-fluid bg-dark footer mt-5 pt-5 wow fadeIn" data-wow-delay="0.1s">
            <div class="container py-5">
                <div class="row g-5">
                    <div class="col-lg-3 col-md-6">
                        <h1 class="text-white mb-4"><i class="fa fa-building text-primary me-3"></i>APEX</h1>
                        <p>Diam dolor diam ipsum sit. Aliqu diam amet diam et eos. Clita erat ipsum et lorem et sit, sed stet lorem sit clita</p>
                    </div>
                    <div class="col-lg-3 col-md-6">
                        <h4 class="text-light mb-4">Address</h4>
                        <p><i class="fa fa-phone-alt me-3"></i>999*****99</p>
                        <p><i class="fa fa-envelope me-3"></i>homeservicefinder999@gmail.com</p>
                    </div>
                    <div class="col-lg-3 col-md-6">
                        <h4 class="text-light mb-4">Quick Links</h4>
                        <a class="btn btn-link" href="about_us.aspx">About Us</a>
                        <a class="btn btn-link" href="profile.aspx">Profile</a>
                        <a class="btn btn-link" href="service.aspx">Our Services</a>
                    </div>
                    <div class="col-lg-3 col-md-6">
                        <h4 class="text-light mb-4">Newsletter</h4>
                        <p>Home Service Finder is a smart platform developed as an academic project to connect users with trusted home service professionals efficiently and securely.</p>
                    </div>
                </div>
            </div>
            <div class="container-fluid copyright">
                <div class="container">
                    <div class="row">
                        <div class="col-md-6 text-center text-md-start mb-3 mb-md-0">
                            &copy; <a href="#">Home Service Finder</a>, All Right Reserved.
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div id="loaderOverlay" class="loader-overlay">
            <div class="spinner-border text-danger" role="status">
                <span class="visually-hidden">Loading...</span>
            </div>
        </div>
        <asp:HiddenField ID="hdnRatingSuccess" runat="server" />

    </form>
    <script type="text/javascript">
        function confirmLogout(btn) {

            // If already confirmed → allow postback
            if (btn.dataset.confirmed === "true") {
                return true;
            }

            Swal.fire({
                title: 'Logout?',
                text: 'Are you sure you want to logout?',
                icon: 'warning',
                showCancelButton: true,
                confirmButtonText: 'Yes, logout',
                cancelButtonText: 'Cancel',
                confirmButtonColor: '#d33'
            }).then((result) => {
                if (result.isConfirmed) {
                    btn.dataset.confirmed = "true";
                    btn.click(); // trigger postback
                }
            });

            return false; // stop immediate postback
        }
    </script>

    <script src="https://code.jquery.com/jquery-3.4.1.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="lib/wow/wow.min.js"></script>
    <script src="lib/easing/easing.min.js"></script>
    <script src="lib/waypoints/waypoints.min.js"></script>
    <script src="lib/owlcarousel/owl.carousel.min.js"></script>

    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

    <script src="js/main.js"></script>

    <script type="text/javascript">
        function confirmCancel(button) {
            // Check if the button is actually a 'Cancel' button based on its text
            if (button.value === "Cancel") {
                // If we have already confirmed via SweetAlert, show loader and allow postback
                if (button.dataset.confirmed) {
                    document.getElementById("loaderOverlay").style.display = "flex";
                    return true;
                }

                // Prevent default submit and show SweetAlert
                Swal.fire({
                    title: 'Are you sure?',
                    text: "You want to cancel this booking!",
                    icon: 'warning',
                    showCancelButton: true,
                    confirmButtonColor: '#d33', // Red color for cancel
                    cancelButtonColor: '#3085d6', // Blue color for back
                    confirmButtonText: 'Yes, cancel it!'
                }).then((result) => {
                    if (result.isConfirmed) {
                        // Set the flag to true so the next click passes the check above
                        button.dataset.confirmed = "true";
                        // Programmatically click the button again to trigger postback
                        button.click();
                    }
                });

                // Return false to stop the immediate postback
                return false;
            }

            // For other actions (like 'Pay' or 'View'), allow immediately
            return true;
        }
    </script>
    <script type="text/javascript">
        window.onload = function () {
            var ratingDone = document.getElementById('<%= hdnRatingSuccess.ClientID %>').value;

            if (ratingDone === "1") {
                Swal.fire({
                    icon: 'success',
                    title: 'Thank you!',
                    text: 'Your rating has been saved successfully.',
                    timer: 2000,
                    showConfirmButton: false
                });

                // reset flag
                document.getElementById('<%= hdnRatingSuccess.ClientID %>').value = "";
            }
        };
    </script>
    <script type="text/javascript">
        window.onpageshow = function (event) {
            if (event.persisted || (window.performance && window.performance.navigation.type === 2)) {
                window.location.reload();
            }
        };

        if (window.history && window.history.pushState) {
            window.onpopstate = function () {
                window.location.reload();
            };
        }
    </script>
</body>
</html>