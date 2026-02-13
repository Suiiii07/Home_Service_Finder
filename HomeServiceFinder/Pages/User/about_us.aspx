<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="about_us.aspx.cs" Inherits="HomeServiceFinder.Pages.User.about_us" %>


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
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <style>
        /* Team Section Styling */
        .team-card {
            border-radius: 12px;
            padding: 30px 20px;
            text-align: center;
            transition: all 0.3s ease;
            border: 2px solid #ff6600;
            height: 100%;
        }

            .team-card:hover {
                transform: translateY(-8px);
                box-shadow: 0 15px 30px rgba(0,0,0,0.08);
                border-color: #ff6600;
            }

        .member-img-container {
            width: 120px;
            height: 120px;
            margin: 0 auto 20px;
            border-radius: 50%;
            padding: 5px;
            border: 2px solid #ff6600;
            overflow: hidden;
        }

            .member-img-container img {
                width: 100%;
                height: 100%;
                object-fit: cover;
                border-radius: 50%;
                /*                filter: grayscale(100%);*/
                transition: 0.3s;
            }

        .team-card:hover img {
            filter: grayscale(0%);
        }

        .team-card h5 {
            font-weight: 700;
            color: #333;
            margin-bottom: 5px;
        }

        .team-card .designation {
            color: #ff6600;
            font-size: 0.85rem;
            font-weight: 600;
            text-uppercase;
            letter-spacing: 1px;
            display: block;
            margin-bottom: 10px;
        }

        .team-card .email {
            font-size: 0.8rem;
            color: #777;
        }

        /* Mentor Profile Style */
        .mentor-wrapper {
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
            border-radius: 20px;
            padding: 40px;
            border-left: 5px solid #ff6600;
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
                    <a href="service_provider.aspx" class="nav-item nav-link">Services Proveder</a>
                    <a href="profile.aspx" id="profile" runat="server" class="nav-item nav-link">Profile</a>
                    <a href="../login_signUp/loginPage.aspx" runat="server" id="signin"
                        class="nav-item nav-link">sign in</a>
                    <a href="service_provider.aspx" class="nav-item nav-link">Book Now</a>
                    <a href="user_booking.aspx" class="nav-item nav-link">Booking History</a>
                    <a href="about_us.aspx" class="nav-item nav-link active">About Us</a>
                    <asp:LinkButton ID="btnLogout" runat="server"
                        CssClass="nav-item nav-link text-danger"
                        OnClientClick="return confirmLogout();">
    <i class="bi bi-box-arrow-right me-1"></i>Logout
                    </asp:LinkButton>

                    <asp:Button ID="btnHiddenLogout" runat="server"
                        OnClick="btnLogout_Click"
                        Style="display: none;" />
                </div>
            </div>
        </nav>
        <div class="container-fluid page-header py-5 mb-5 wow fadeIn" data-wow-delay="0.1s">
            <div class="container text-center py-5">
                <h1 class="display-4 text-white animated slideInDown mb-4">About Us</h1>

            </div>
        </div>
        <div class="container-xxl py-5">
            <div class="container">
                <div class="row g-5">
                    <div class="col-lg-6 wow fadeInUp" data-wow-delay="0.1s">
                        <div class="position-relative overflow-hidden ps-5 pt-5 h-100 experience-img-container">
                            <img class="position-absolute w-100 h-100" src="img/aboutUs.svg" alt=""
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
                            <div class="border-start border-5 border-primary ps-4 mb-5">
                                <h6 class="text-body text-uppercase mb-2">About Us</h6>
                                <h1 class="display-6 mb-0">Connecting Homes with Trusted Service Professionals
                                </h1>

                            </div>
                            <p>
                                Home Service Finder is a smart platform designed to make booking home services
                                    simple, fast, and reliable.
                                    Whether you need an electrician, plumber, cleaner, or technician, we help you find
                                    verified professionals
                                    near you with just a few clicks.
                            </p>

                            <p class="mb-4">
                                Our goal is to eliminate the hassle of searching for trusted service providers. We
                                    ensure quality service,
                                    pricing, and timely support so that your home service needs are handled efficiently
                                    and safely.
                            </p>

                            <div class="border-top mt-4 pt-4">
                                <div class="row g-4">
                                    <div class="col-sm-4 d-flex wow fadeIn" data-wow-delay="0.1s">
                                        <i class="fa fa-check fa-2x text-primary flex-shrink-0 me-3"></i>
                                        <h6 class="mb-0">On-Time Service Delivery</h6>

                                    </div>
                                    <div class="col-sm-4 d-flex wow fadeIn" data-wow-delay="0.3s">
                                        <i class="fa fa-check fa-2x text-primary flex-shrink-0 me-3"></i>
                                        <h6 class="mb-0">Easy Booking Anytime</h6>

                                    </div>
                                    <div class="col-sm-4 d-flex wow fadeIn" data-wow-delay="0.5s">
                                        <i class="fa fa-check fa-2x text-primary flex-shrink-0 me-3"></i>
                                        <h6 class="mb-0">Verified & Trusted Professionals</h6>

                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="container-xxl py-5 bg-light">
            <div class="container">
                <div class="text-center mx-auto mb-5 wow fadeInUp" data-wow-delay="0.1s" style="max-width: 700px;">
                    <h6 class="section-title bg-white text-center text-primary px-3 mb-3">Our Experts</h6>
                    <h1 class="display-5 mb-4">The Creative Minds Behind APEX</h1>
                    <p class="text-muted">Our diverse team of developers works together to revolutionize how you find and book home services, ensuring reliability and quality in every click.</p>
                </div>

                <div class="row g-4">


                    <div class="col-lg-4 col-md-6 wow fadeInUp" data-wow-delay="0.2s">
                        <div class="team-card">
                            <div class="member-img-container">
                                <img src="https://cdn-icons-png.flaticon.com/512/4140/4140037.png" alt="Anuj R. Mehta" />
                            </div>
                            <span class="designation">Lead Developer</span>
                            <h5>Anuj R. Mehta</h5>
                            <p class="email"><i class="far fa-envelope me-2"></i>23020201108@darshan.ac.in</p>
                        </div>
                    </div>
                    <div class="col-lg-4 col-md-6 wow fadeInUp" data-wow-delay="0.1s">
                        <div class="team-card">
                            <div class="member-img-container">
                                <img src="https://cdn-icons-png.flaticon.com/512/4140/4140037.png" alt="Tanmay R. Adesara" />
                            </div>
                            <span class="designation">UI/UX Designer</span>
                            <h5>Tanmay R. Adesara</h5>
                            <p class="email"><i class="far fa-envelope me-2"></i>23020201001@darshan.ac.in</p>
                        </div>
                    </div>

                    <div class="col-lg-4 col-md-6 wow fadeInUp" data-wow-delay="0.3s">
                        <div class="team-card">
                            <div class="member-img-container">
                                <img src="https://cdn-icons-png.flaticon.com/512/4140/4140037.png" alt="Dev R. Parmar" />
                            </div>
                            <span class="designation">Database Architect</span>
                            <h5>Dev R. Parmar</h5>
                            <p class="email"><i class="far fa-envelope me-2"></i>23020201126@darshan.ac.in</p>
                        </div>
                    </div>

                    <div class="col-lg-4 col-md-6 wow fadeInUp" data-wow-delay="0.4s">
                        <div class="team-card">
                            <div class="member-img-container">
                                <img src="https://cdn-icons-png.flaticon.com/512/4140/4140037.png" alt="Tejas D. Pithva" />
                            </div>
                            <span class="designation">Backend Developer</span>
                            <h5>Tejas D. Pithva</h5>
                            <p class="email"><i class="far fa-envelope me-2"></i>23020201132@darshan.ac.in</p>
                        </div>
                    </div>

                    <div class="col-lg-4 col-md-6 wow fadeInUp" data-wow-delay="0.5s">
                        <div class="team-card">
                            <div class="member-img-container">
                                <img src="https://cdn-icons-png.flaticon.com/512/4140/4140037.png" alt="Tirth S. Kagathara" />
                            </div>
                            <span class="designation">Frontend Developer</span>
                            <h5>Tirth S. Kagathara</h5>
                            <p class="email"><i class="far fa-envelope me-2"></i>23020201413@darshan.ac.in</p>
                        </div>
                    </div>

                    <div class="col-lg-4 col-md-6 wow fadeInUp" data-wow-delay="0.6s">
                        <div class="mentor-wrapper h-100 d-flex flex-column justify-content-center">
                            <h6 class="text-primary text-uppercase mb-2">Project Guide</h6>
                            <h4 class="mb-2">Prof. Akash N. Siddhpura</h4>
                            <p class="small text-muted mb-0">Expert guidance in Software Engineering and System Architecture.</p>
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
                            Home Service Finder is a smart platform developed as an academic project to connect users with trusted home service professionals efficiently and securely.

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
                        <p>Dolor amet sit justo amet elitr clita ipsum elitr est.</p>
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

    </form>

    <script src="https://code.jquery.com/jquery-3.4.1.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="lib/wow/wow.min.js"></script>
    <script src="lib/easing/easing.min.js"></script>
    <script src="lib/waypoints/waypoints.min.js"></script>
    <script src="lib/owlcarousel/owl.carousel.min.js"></script>

    <script src="js/main.js"></script>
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
</body>

</html>