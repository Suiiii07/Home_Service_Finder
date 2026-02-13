<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="service_provider.aspx.cs" Inherits="HomeServiceFinder.Pages.User.service_provider1" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml" lang="en">

<head runat="server">
    <meta charset="utf-8" />
    <title>Select Provider - Apex</title>
    <meta content="width=device-width, initial-scale=1.0" name="viewport" />

    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="" />
    <link
        href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500&family=Poppins:wght@600;700&display=swap"
        rel="stylesheet" />

    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.10.0/css/all.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.4.1/font/bootstrap-icons.css" rel="stylesheet" />

    <link href="css/bootstrap.min.css" rel="stylesheet" />
    <link href="css/style.css" rel="stylesheet" />
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <style>
        :root {
            --apex-orange: #f27b0c;
            --apex-dark: #1a1a1a;
            --apex-light: #f8f9fa;
        }

        /* FIXED: Background Image Added */
        .page-header {
            background: linear-gradient(rgba(0, 0, 0, 0.7), rgba(0, 0, 0, 0.7)), url('img/carousel-1.jpg');
            background-position: center center;
            background-repeat: no-repeat;
            background-size: cover;
            padding: 80px 0;
            color: white;
            text-align: center;
            border-bottom: 5px solid var(--apex-orange);
            margin-bottom: 40px;
        }

        .provider-card {
            background: white;
            border-radius: 12px;
            padding: 20px;
            display: flex;
            align-items: center;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.05);
            transition: all 0.3s ease;
            border-left: 5px solid transparent;
            margin-bottom: 20px;
        }

            .provider-card:hover {
                transform: translateY(-5px);
                box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
                border-left: 5px solid var(--apex-orange);
            }

        .p-img {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            object-fit: cover;
            margin-right: 20px;
        }

        .p-rating i {
            color: #ffc107;
            font-size: 0.9rem;
        }

        .btn-select {
            margin-left: auto;
            border: 2px solid var(--apex-orange);
            color: var(--apex-orange);
            background: transparent;
            border-radius: 50px;
            padding: 5px 25px;
            font-weight: 600;
            transition: 0.3s;
            text-decoration: none;
        }

            .btn-select:hover {
                background: var(--apex-orange);
                color: white;
            }

        /* =======================
   APEX BOOKING MODAL
======================= */

        .modal-content {
            border-radius: 16px;
            border: none;
            box-shadow: 0 20px 50px rgba(0, 0, 0, 0.25);
            overflow: hidden;
        }

        /* Header */
        .modal-header {
            background: linear-gradient(135deg, #1a1a1a, #2b2b2b);
            color: white;
            border-bottom: 3px solid #f27b0c;
        }

        .modal-title {
            font-weight: 700;
            color: #f27b0c;
        }

        .btn-close-white {
            filter: invert(1);
        }

        /* LEFT PROFILE PANEL */
        .modal-profile-box {
            background: linear-gradient(180deg, #f8f9fa, #eeeeee);
            padding: 30px 20px;
            text-align: center;
            height: 100%;
            border-right: 1px solid #ddd;
        }

        .modal-img {
            width: 120px;
            height: 120px;
            border-radius: 50%;
            object-fit: cover;
            border: 4px solid #f27b0c;
            margin-bottom: 15px;
            background: white;
        }

        #mName {
            color: #1a1a1a;
        }

        #mRole {
            font-size: 0.9rem;
        }

        /* Rating badge */
        .modal-profile-box .bg-white {
            border-radius: 30px;
            font-size: 0.9rem;
        }

        /* RIGHT SIDE */
        .modal-body h5 {
            font-weight: 700;
        }

        /* TIME SLOTS */
        .time-slot-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 10px;
        }

        .time-slot {
            border: 1px solid #ddd;
            padding: 10px;
            border-radius: 8px;
            cursor: pointer;
            text-align: center;
            font-size: 0.9rem;
            transition: all 0.25s ease;
        }

            .time-slot:hover {
                border-color: #f27b0c;
                color: #f27b0c;
            }

            .time-slot.active {
                background: #f27b0c;
                color: white;
                border-color: #f27b0c;
                box-shadow: 0 5px 15px rgba(242, 123, 12, 0.4);
            }

        /* CONFIRM BUTTON */
        .btn-confirm {
            background: #1a1a1a;
            color: white;
            width: 100%;
            padding: 14px;
            font-weight: 700;
            border-radius: 10px;
            border: none;
            margin-top: 25px;
            transition: 0.3s;
        }

            .btn-confirm:hover {
                background: #f27b0c;
            }

        /* Responsive Adjustments */
        @media (max-width: 768px) {
            .modal-profile-box {
                border-right: none;
                border-bottom: 1px solid #ddd;
                padding-bottom: 20px;
                margin-bottom: 20px;
            }

            .time-slot-grid {
                grid-template-columns: repeat(2, 1fr);
            }

            .provider-card {
                flex-direction: column;
                text-align: center;
            }

            .p-img {
                margin-right: 0;
                margin-bottom: 15px;
            }

            .btn-select {
                margin-left: 0;
                margin-top: 15px;
                width: 100%;
            }
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">
        <div id="spinner"
            class="show bg-white position-fixed translate-middle w-100 vh-100 top-50 start-50 d-flex align-items-center justify-content-center">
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
            <a href="user_dashboard.aspx" class="navbar-brand d-flex align-items-center">
                <h1 class="m-0"><i class="fa fa-building text-primary me-3"></i>APEX</h1>
            </a>
            <button type="button" class="navbar-toggler" data-bs-toggle="collapse" data-bs-target="#navbarCollapse">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarCollapse">
                <div class="navbar-nav ms-auto py-3 py-lg-0">
                    <a href="user_dashboard.aspx" class="nav-item nav-link">Home</a>
                    <a href="service.aspx" class="nav-item nav-link">Our Services</a>
                    <a href="service_provider.aspx" class="nav-item nav-link active">Services Proveder</a>
                    <a href="profile.aspx" id="profile" runat="server" class="nav-item nav-link">Profile</a>
                    <a href="service_provider.aspx" class="nav-item nav-link">Book Now</a>
                    <a href="user_booking.aspx" class="nav-item nav-link">Booking History</a>
                    <a href="about_us.aspx" class="nav-item nav-link">About Us</a>
                    <asp:LinkButton ID="btnLogout" runat="server"
                        CssClass="nav-item nav-link text-danger"
                        OnClientClick="return confirmLogout();">
    <i class="bi bi-box-arrow-right me-1"></i> Logout
                    </asp:LinkButton>

                    <asp:Button ID="btnHiddenLogout" runat="server"
                        OnClick="btnLogout_Click"
                        Style="display: none;" />


                </div>
            </div>
        </nav>

        <div class="container-fluid page-header py-5 mb-5 wow fadeIn" data-wow-delay="0.1s">
            <div class="container text-center py-5">
                <h1 class="display-4 text-white animated slideInDown mb-4">Choose a Provider</h1>
                <p class="text-white">Select the best expert for your home needs</p>
            </div>
        </div>

        <div class="container mb-5">
            <div class="mb-4">
                <asp:DropDownList ID="ddlServices" runat="server" CssClass="form-select" AutoPostBack="true"
                    OnSelectedIndexChanged="ddlServices_SelectedIndexChanged">
                    <asp:ListItem Text="-- All Services --" Value="0" />
                </asp:DropDownList>
            </div>


            <div class="row">
                <div class="col-lg-10 mx-auto">
                    <div class="row">

                        <asp:Repeater ID="rptProviders" runat="server">
                            <ItemTemplate>
                                <div class="col-md-6 mb-4">
                                    <div class="provider-card wow fadeInUp" data-wow-delay="0.1s">
                                        <img src='https://cdn-icons-png.flaticon.com/512/4140/4140048.png'
                                            class="p-img" alt="Provider"
                                            onerror="this.src='img/testimonial-1.jpg';" />
                                        <div class="p-details">
                                            <h5 class="mb-1">
                                                <%# Eval("User_Name") %>
                                            </h5>
                                            <h6 class="mb-1">
                                                <%# Eval("Service_Name") %>
                                            </h6>
                                            <small class="text-muted d-block mb-2">
                                                <i class="fa fa-tools me-1"></i>
                                                <%# Eval("SP_Experience") %> Years Experience
                                            </small>
                                            <div class="p-rating">
                                                <%# GetRatingStars(Eval("SP_AverageRating")) %>
                                                <span class="text-muted ms-2">(<%# String.Format("{0:0.0}",
                                                                Eval("SP_AverageRating")) %>)
                                                </span>
                                            </div>

                                        </div>
                                        <button type="button" class="btn btn-select"
                                            onclick="openModal(
                                                '<%# Eval("User_Name") %>',
                                                'Service Provider',
                                                '<%# Math.Round(Convert.ToDouble(Eval("SP_AverageRating")), 1) %>',
                                                'https://cdn-icons-png.flaticon.com/512/4140/4140048.png',
                                                '<%# Eval("SP_ID") %>',
                                                '<%# Eval("Equipment_ID") %>',
                                                '<%# Eval("SP_MinimumPrice") %>'
                                            )">
                                            Select
                                        </button>

                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                        <asp:Label ID="lblMessage" runat="server"></asp:Label>
                    </div>
                </div>

            </div>
        </div>
        <div class="modal fade" id="bookingModal" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-lg modal-dialog-centered">
                <div class="modal-content overflow-hidden">

                    <div class="modal-header">
                        <h5 class="modal-title">Book Appointment</h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"
                            aria-label="Close">
                        </button>
                    </div>

                    <div class="modal-body p-0">
                        <div class="row g-0">

                            <div class="col-md-4">
                                <div class="modal-profile-box">
                                    <img id="mImg" src="" class="modal-img shadow-sm" />
                                    <h4 id="mName" class="fw-bold mb-1">...</h4>
                                    <p id="mRole" class="text-muted mb-3">...</p>

                                    <div class="bg-white p-2 rounded shadow-sm d-inline-block px-4">
                                        <i class="fa fa-star text-warning"></i>
                                        <strong id="mRating"></strong>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-8 p-4">
                                <h5 class="fw-bold mb-3 text-dark border-bottom pb-2">Select Schedule</h5>

                                <div class="mb-3">
                                    <label class="fw-bold small text-muted">DATE</label>
                                    <asp:TextBox ID="txtDate" runat="server" TextMode="Date" CssClass="form-control"
                                        required="true"></asp:TextBox>
                                </div>

                                <label class="fw-bold small text-muted">AVAILABLE SLOTS</label>
                                <div class="time-slot-grid">
                                    <div class="time-slot" onclick="selectTime(this, '09:00 AM TO 11:00 AM')">
                                        09:00
                                            AM TO 11:00 AM
                                    </div>
                                    <div class="time-slot" onclick="selectTime(this, '11:00 AM TO 01:00 PM')">
                                        11:00
                                            AM TO 01:00 PM
                                    </div>
                                    <div class="time-slot" onclick="selectTime(this, '01:00 AM TO 03:00 PM')">
                                        01:00
                                            PM TO 03:00 PM
                                    </div>
                                    <div class="time-slot" onclick="selectTime(this, '03:00 PM TO 05:00 PM')">
                                        03:00
                                            PM TO 05:00 PM
                                    </div>
                                    <div class="time-slot" onclick="selectTime(this, '05:00 PM TO 07:00 PM')">
                                        05:00
                                            PM TO 07:00 PM
                                    </div>
                                </div>
                                <small id="errTime" class="text-danger" style="display: none;">Please select a time
                                        slot.</small>


                                <asp:Button ID="btnBook" runat="server" Text="Confirm & Book"
                                    CssClass="btn btn-confirm" OnClientClick="return validate();"
                                    OnClick="btnBook_Click" />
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
                        <p>
                            Diam dolor diam ipsum sit. Aliqu diam amet diam et eos. Clita erat ipsum et lorem et sit,
                                sed stet lorem sit clita
                        </p>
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
        <asp:HiddenField ID="hfProviderName" runat="server" />
        <asp:HiddenField ID="hfProviderID" runat="server" />
        <asp:HiddenField ID="hfEquipmentID" runat="server" />
        <asp:HiddenField ID="hfSelectedTime" runat="server" />
        <asp:HiddenField ID="hfMinimumPrice" runat="server" />


        <script src="https://code.jquery.com/jquery-3.4.1.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.0/dist/js/bootstrap.bundle.min.js"></script>
        <script src="lib/wow/wow.min.js"></script>
        <script src="js/main.js"></script>
        <script>
            // Open Modal
            function openModal(name, role, rating, img, sid, eid, min) {
                document.getElementById('mName').innerText = name;
                document.getElementById('mRole').innerText = role;
                document.getElementById('mRating').innerText = rating;
                document.getElementById('mImg').src = img;

                // Set Hidden Field
                document.getElementById('<%= hfProviderName.ClientID %>').value = name;
                document.getElementById('<%= hfProviderID.ClientID %>').value = sid;
                document.getElementById('<%= hfEquipmentID.ClientID %>').value = eid;
                document.getElementById('<%= hfMinimumPrice.ClientID %>').value = min;

                // Reset Time
                document.getElementById('<%= hfSelectedTime.ClientID %>').value = '';
                document.querySelectorAll('.time-slot').forEach(el => el.classList.remove('active'));

                new bootstrap.Modal(document.getElementById('bookingModal')).show();
            }

            // Select Time
            function selectTime(el, time) {
                document.querySelectorAll('.time-slot').forEach(item => item.classList.remove('active'));
                el.classList.add('active');
                document.getElementById('<%= hfSelectedTime.ClientID %>').value = time;
                document.getElementById('errTime').style.display = 'none';
            }

            // Validation
            function validate() {
                if (document.getElementById('<%= hfSelectedTime.ClientID %>').value === '') {
                    document.getElementById('errTime').style.display = 'block';
                    return false;
                }
                return true;
            }
            document.getElementById('<%= txtDate.ClientID %>').setAttribute(
                'min', new Date(new Date().setDate(new Date().getDate() + 1))
                    .toISOString().split('T')[0]
            );

        </script>


        <script>
            function confirmLogout() {
                Swal.fire({
                    title: 'Are you sure?',
                    text: "You will be logged out of your session!",
                    icon: 'warning',
                    showCancelButton: true,
                    confirmButtonColor: '#3085d6',
                    cancelButtonColor: '#d33',
                    confirmButtonText: 'Yes, logout!'
                }).then((result) => {
                    if (result.isConfirmed) {
                        __doPostBack('<%= btnHiddenLogout.UniqueID %>', '');
                    }
                });

                return false; // stop normal postback
            }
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

    </form>
</body>

</html>