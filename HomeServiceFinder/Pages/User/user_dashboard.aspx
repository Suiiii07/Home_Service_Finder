<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="user_dashboard.aspx.cs" Inherits="HomeServiceFinder.Pages.User.user_dashboard" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml" lang="en">

<head runat="server">
    <meta charset="utf-8" />
    <title>Apex - Home Service Finder</title>
    <meta content="width=device-width, initial-scale=1.0" name="viewport" />
    <meta content="" name="keywords" />
    <meta content="" name="description" />

    <link href="img/favicon.ico" rel="icon" />

    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
    <link
        href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500&family=Poppins:wght@600;700&display=swap"
        rel="stylesheet" />

    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.10.0/css/all.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.4.1/font/bootstrap-icons.css" rel="stylesheet" />

    <link href="lib/animate/animate.min.css" rel="stylesheet" />
    <link href="lib/owlcarousel/assets/owl.carousel.min.css" rel="stylesheet" />

    <link href="css/bootstrap.min.css" rel="stylesheet" />

    <link href="css/style.css" rel="stylesheet" />
</head>

<body>
    <form id="form1" runat="server">
        <asp:Label ID="lblMessage" runat="server"></asp:Label>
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
                    <a href="user_dashboard.aspx" class="nav-item nav-link active">Home</a>
                    <a href="service.aspx" class="nav-item nav-link">Our Services</a>
                    <a href="service_provider.aspx" class="nav-item nav-link">Services Proveder</a>
                    <a href="profile.aspx" id="profile" runat="server" class="nav-item nav-link">Profile</a>
                    <a href="../login_signUp/loginPage.aspx" runat="server" id="signin"
                        class="nav-item nav-link">sign in</a>
                    <a href="service_provider.aspx" class="nav-item nav-link">Book Now</a>
                    <a href="user_booking.aspx" class="nav-item nav-link">Booking History</a>
                    <a href="about_us.aspx" class="nav-item nav-link">About Us</a>
                    <asp:LinkButton ID="btnLogout" runat="server" CssClass="nav-item nav-link text-danger"
                        OnClientClick="return confirmLogout();">
    <i class="bi bi-box-arrow-right me-1"></i> Logout
                    </asp:LinkButton>

                    <asp:Button ID="btnHiddenLogout" runat="server" OnClick="btnLogout_Click" Style="display: none;" />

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
                                    // Trigger the hidden button click to fire the server-side event
                                    document.getElementById('<%= btnHiddenLogout.ClientID %>').click();
                                }
                            });
                            return false; // Prevent the initial LinkButton postback
                        }
                    </script>
                </div>
            </div>
        </nav>
        <div class="container-fluid p-0 mb-5 wow fadeIn" data-wow-delay="0.1s">
            <div id="header-carousel" class="carousel slide" data-bs-ride="carousel">
                <div class="carousel-inner">
                    <div class="carousel-item active">
                        <img class="w-100" src="img/carousel-1.jpg" alt="Image" />
                        <div class="carousel-caption">
                            <div class="container">
                                <div class="row justify-content-center">
                                    <div class="col-12 col-lg-10">
                                        <h5 class="text-light text-uppercase mb-3 animated slideInDown">Welcome to
                                                Home Service Finder</h5>
                                        <h1 class="display-2 text-light mb-3 animated slideInDown">Book Trusted Home
                                                Services Online</h1>
                                        <ol class="breadcrumb mb-4 pb-2">
                                            <li class="breadcrumb-item fs-5 text-light">Plumbing</li>
                                            <li class="breadcrumb-item fs-5 text-light">Cleaning</li>
                                            <li class="breadcrumb-item fs-5 text-light">Electrical</li>
                                        </ol>

                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="carousel-item">
                        <img class="w-100" src="img/carousel-2.jpg" alt="Image" />
                        <div class="carousel-caption">
                            <div class="container">
                                <div class="row justify-content-center">
                                    <div class="col-12 col-lg-10">
                                        <h5 class="text-light text-uppercase mb-3 animated slideInDown">Welcome to
                                                Apex</h5>
                                        <h1 class="display-2 text-light mb-3 animated slideInDown">Professional
                                                Tiling & Painting Services</h1>
                                        <ol class="breadcrumb mb-4 pb-2">
                                            <li class="breadcrumb-item fs-5 text-light">Commercial</li>
                                            <li class="breadcrumb-item fs-5 text-light">Residential</li>
                                            <li class="breadcrumb-item fs-5 text-light">Industrial</li>
                                        </ol>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <button class="carousel-control-prev" type="button" data-bs-target="#header-carousel"
                    data-bs-slide="prev">
                    <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                    <span class="visually-hidden">Previous</span>
                </button>
                <button class="carousel-control-next" type="button" data-bs-target="#header-carousel"
                    data-bs-slide="next">
                    <span class="carousel-control-next-icon" aria-hidden="true"></span>
                    <span class="visually-hidden">Next</span>
                </button>
            </div>
        </div>
        <div class="container-xxl py-5">
            <div class="container">
                <div class="row g-5">
                    <div class="col-lg-6 wow fadeInUp" data-wow-delay="0.1s">
                        <div class="position-relative overflow-hidden ps-5 pt-5 h-100 experience-img-container">
                            <img class="position-absolute w-100 h-100" src="img/trust.jpg" alt=""
                                style="object-fit: cover;" />
                            <div class="position-absolute top-0 start-0 bg-white pe-3 pb-3 experience-badge">
                                <div
                                    class="d-flex flex-column justify-content-center text-center bg-primary h-100 p-3">
                                    <h1 class="text-white">25</h1>
                                    <h2 class="text-white">Years</h2>
                                    <h5 class="text-white mb-0">Experience</h5>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-6 wow fadeInUp" data-wow-delay="0.5s">
                        <div class="h-100">
                            <h6 class="text-body text-uppercase mb-2">About Home Service Finder</h6>
                            <h1 class="display-6 mb-0">Trusted Services At Your Doorstep!</h1>
                            <p>
                                We help you book verified home service professionals easily. From plumbing and
                                    cleaning to electrical work, find experts near you and schedule appointments
                                    instantly.
                            </p>
                            <p class="mb-4">
                                Our platform ensures quality, affordability, and timely services for
                                    every home. Trusted by hundreds of users, we simplify your daily chores.
                            </p>

                            <div class="border-top mt-4 pt-4">
                                <div class="row g-4">
                                    <div class="col-sm-4 d-flex wow fadeIn" data-wow-delay="0.1s">
                                        <i class="fa fa-check fa-2x text-primary flex-shrink-0 me-3"></i>
                                        <h6 class="mb-0">Ontime at services</h6>
                                    </div>
                                    <div class="col-sm-4 d-flex wow fadeIn" data-wow-delay="0.3s">
                                        <i class="fa fa-check fa-2x text-primary flex-shrink-0 me-3"></i>
                                        <h6 class="mb-0">24/7 hours services</h6>
                                    </div>
                                    <div class="col-sm-4 d-flex wow fadeIn" data-wow-delay="0.5s">
                                        <i class="fa fa-check fa-2x text-primary flex-shrink-0 me-3"></i>
                                        <h6 class="mb-0">Verified professionals</h6>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="container-fluid my-5 p-0">
            <div class="row g-0">
                <div class="col-xl-3 col-sm-6 wow fadeIn" data-wow-delay="0.1s">
                    <div class="position-relative">
                        <img class="img-fluid w-100" src="img/fact-1.jpg" alt="" />
                        <div class="facts-overlay">
                            <h1 class="display-1">01</h1>
                            <h4 class="text-white mb-3">Plumbing Services</h4>
                            <p class="text-white">
                                Aliqu diam amet diam et eos erat ipsum lorem stet lorem sit clita
                                    duo justo erat amet
                            </p>
                            <a class="text-white small" href="">READ MORE<i class="fa fa-arrow-right ms-3"></i></a>
                        </div>
                    </div>
                </div>
                <div class="col-xl-3 col-sm-6 wow fadeIn" data-wow-delay="0.3s">
                    <div class="position-relative">
                        <img class="img-fluid w-100" src="img/fact-2.jpg" alt="" />
                        <div class="facts-overlay">
                            <h1 class="display-1">02</h1>
                            <h4 class="text-white mb-3">Home Cleaning</h4>
                            <p class="text-white">
                                Aliqu diam amet diam et eos erat ipsum lorem stet lorem sit clita
                                    duo justo erat amet
                            </p>
                            <a class="text-white small" href="">READ MORE<i class="fa fa-arrow-right ms-3"></i></a>
                        </div>
                    </div>
                </div>
                <div class="col-xl-3 col-sm-6 wow fadeIn" data-wow-delay="0.5s">
                    <div class="position-relative">
                        <img class="img-fluid w-100" src="img/fact-3.jpg" alt="" />
                        <div class="facts-overlay">
                            <h1 class="display-1">03</h1>
                            <h4 class="text-white mb-3">Electrical Work</h4>
                            <p class="text-white">
                                Aliqu diam amet diam et eos erat ipsum lorem stet lorem sit clita
                                    duo justo erat amet
                            </p>
                            <a class="text-white small" href="">READ MORE<i class="fa fa-arrow-right ms-3"></i></a>
                        </div>
                    </div>
                </div>
                <div class="col-xl-3 col-sm-6 wow fadeIn" data-wow-delay="0.7s">
                    <div class="position-relative">
                        <img class="img-fluid w-100" src="img/fact-4.jpg" alt="" />
                        <div class="facts-overlay">
                            <h1 class="display-1">04</h1>
                            <h4 class="text-white mb-3">Appliance Repair</h4>
                            <p class="text-white">
                                Aliqu diam amet diam et eos erat ipsum lorem stet lorem sit clita
                                    duo justo erat amet
                            </p>
                            <a class="text-white small" href="">READ MORE<i class="fa fa-arrow-right ms-3"></i></a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="container-xxl py-5">
            <div class="container">
                <div class="row g-5">
                    <div class="col-lg-6 wow fadeInUp" data-wow-delay="0.1s">
                        <div class="border-start border-5 border-primary ps-4 mb-5">
                            <h6 class="text-body text-uppercase mb-2">Why Choose Us!</h6>
                            <h1 class="display-6 mb-0">Our Specialization And Company Features</h1>
                        </div>
                        <p class="mb-5">
                            Tempor erat elitr rebum at clita. Diam dolor diam ipsum sit. Aliqu diam amet
                                diam et eos. Clita erat ipsum et lorem et sit, sed stet lorem sit clita duo justo magna
                                dolore erat amet
                        </p>
                        <div class="row gy-5 gx-4">
                            <div class="col-sm-6 wow fadeIn" data-wow-delay="0.1s">
                                <div class="d-flex align-items-center mb-3">
                                    <i class="fa fa-check fa-2x text-primary flex-shrink-0 me-3"></i>
                                    <h6 class="mb-0">Verified Service Professionals</h6>
                                </div>
                                <span>Magna sea eos sit dolor, ipsum amet ipsum lorem diam</span>
                            </div>
                            <div class="col-sm-6 wow fadeIn" data-wow-delay="0.2s">
                                <div class="d-flex align-items-center mb-3">
                                    <i class="fa fa-check fa-2x text-primary flex-shrink-0 me-3"></i>
                                    <h6 class="mb-0">Wide Range of Home Services</h6>
                                </div>
                                <span>Magna sea eos sit dolor, ipsum amet ipsum lorem diam</span>
                            </div>
                            <div class="col-sm-6 wow fadeIn" data-wow-delay="0.3s">
                                <div class="d-flex align-items-center mb-3">
                                    <i class="fa fa-check fa-2x text-primary flex-shrink-0 me-3"></i>
                                    <h6 class="mb-0">Easy Online Booking</h6>
                                </div>
                                <span>Magna sea eos sit dolor, ipsum amet ipsum lorem diam</span>
                            </div>
                            <div class="col-sm-6 wow fadeIn" data-wow-delay="0.4s">
                                <div class="d-flex align-items-center mb-3">
                                    <i class="fa fa-check fa-2x text-primary flex-shrink-0 me-3"></i>
                                    <h6 class="mb-0">Affordable & Transparent Pricing</h6>
                                </div>
                                <span>Magna sea eos sit dolor, ipsum amet ipsum lorem diam</span>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-6 wow fadeInUp" data-wow-delay="0.5s">
                        <div class="position-relative overflow-hidden ps-5 pt-5 h-100 experience-img-container">
                            <img class="position-absolute w-100 h-100" src="img/aboutUs.jpeg" alt=""
                                style="object-fit: cover;" />
                            <div class="position-absolute top-0 start-0 bg-white pe-3 pb-3 experience-badge">
                                <div
                                    class="d-flex flex-column justify-content-center text-center bg-primary h-100 p-3">
                                    <h1 class="text-white">25</h1>
                                    <h2 class="text-white">Years</h2>
                                    <h5 class="text-white mb-0">Experience</h5>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="container-xxl py-5">
            <div class="container">
                <div class="row g-5 align-items-end mb-5">
                    <div class="servicesClass">
                        <h1>Available Home Services</h1>
                        <a class="btn btn-primary py-3 px-5" href="service.aspx">View All Services</a>

                    </div>
                    <asp:Repeater ID="rptWorkers" runat="server">
                        <ItemTemplate>
                            <div class="col-lg-4 col-md-6 wow fadeInUp"
                                data-wow-delay="<%# (Container.ItemIndex % 3) * 0.2 %>s">
                                <a href="service_provider.aspx?sid=<%# Eval(" Service_ID") %>" class="service-link">
                                    <div class="service-item bg-light overflow-hidden h-100">
                                        <img class="img-fluid" src="<%# Eval("img") %>" alt="" />
                                        <div class="service-text position-relative text-center h-100 p-4">
                                            <h4 class="mb-3">
                                                <%# Eval("Service_Name") %>
                                            </h4>
                                            <div class="btn btn-primary py-2 px-4">View Providers</div>
                                        </div>
                                    </div>
                                </a>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>

                    <asp:Label ID="Label1" Text="" runat="server"></asp:Label>
                </div>
            </div>
        </div>
        <div class="container-fluid bg-dark footer mt-5 pt-5 wow fadeIn" data-wow-delay="0.1s">
            <div class="container py-5">
                <div class="row g-5">
                    <div class="col-lg-3 col-md-6">
                        <h1 class="text-white mb-4"><i class="fa fa-building text-primary me-3"></i>APEX</h1>
                        <p>
                            Home Service Finder connects you with trusted professionals for plumbing, cleaning,
                                electrical work, and more. Book services online quickly and easily.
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
        <script src="https://code.jquery.com/jquery-3.4.1.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.0/dist/js/bootstrap.bundle.min.js"></script>
        <script src="lib/wow/wow.min.js"></script>
        <script src="lib/easing/easing.min.js"></script>
        <script src="lib/waypoints/waypoints.min.js"></script>
        <script src="lib/owlcarousel/owl.carousel.min.js"></script>
        <script src="https://code.jquery.com/jquery-3.4.1.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.0/dist/js/bootstrap.bundle.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
        <script src="js/main.js"></script>

        <script type="text/javascript">
            // This event fires every time the page is shown, including via the Back Button
            window.onpageshow = function (event) {
                // If page is loaded from cache (back button), force a server reload
                if (event.persisted || (window.performance && window.performance.navigation.type === 2)) {
                    window.location.reload();
                }
            };

            // This prevents the user from "Backing" into a logged-in state 
            // by clearing the hash immediately
            if (window.history && window.history.pushState) {
                window.onpopstate = function () {
                    // Since this is the landing page, we just reload it to refresh the UI
                    window.location.reload();
                };
            }
        </script>
    </form>
</body>
</html>