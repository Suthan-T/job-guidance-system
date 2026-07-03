<%@ page contentType="text/html;charset=UTF-8" language="java"%>

<%@ include file="/includes/header.jsp"%>
<%@ include file="/includes/navbar.jsp"%>

<!-- Hero Section -->
<section class="hero bg-light py-5">
    <div class="container">

        <div class="row align-items-center">

            <div class="col-lg-6">

                <h1 class="display-5 fw-bold">
                    Find Your Dream Career
                </h1>

                <p class="lead mt-3">
                    Explore companies, job roles, required skills, and
                    career opportunities all in one place.
                </p>

                <div class="mt-4">

                    <a href="<%= request.getContextPath() %>/company/list"
                        class="btn btn-primary btn-lg">

                        Browse Companies

                    </a>

                    <a href="<%=request.getContextPath() %>>/jobrole/list"
                        class="btn btn-outline-primary btn-lg ms-2">

                        Explore Jobs

                    </a>

                </div>

            </div>

            <div class="col-lg-6">

                <div class="card shadow">

                    <div class="card-body">

                        <h4 class="mb-3">
                            Search Career
                        </h4>

                        <form>

                            <div class="mb-3">

                                <input
                                    type="text"
                                    class="form-control"
                                    placeholder="Company Name">

                            </div>

                            <div class="mb-3">

                                <input
                                    type="text"
                                    class="form-control"
                                    placeholder="Job Role">

                            </div>

                            <button class="btn btn-success w-100">

                                Search

                            </button>

                        </form>

                    </div>

                </div>

            </div>

        </div>

    </div>
</section>

<!-- Features -->

<section class="py-5">

    <div class="container">

        <div class="text-center mb-5">

            <h2>Our Services</h2>

            <p class="text-muted">
                Everything you need to plan your career.
            </p>

        </div>

        <div class="row g-4">

            <div class="col-md-4">

                <div class="card shadow-sm h-100">

                    <div class="card-body text-center">

                        <i class="bi bi-building text-primary display-4"></i>

                        <h4 class="mt-3">
                            Companies
                        </h4>

                        <p>
                            View top companies with complete information.
                        </p>

                    </div>

                </div>

            </div>

            <div class="col-md-4">

                <div class="card shadow-sm h-100">

                    <div class="card-body text-center">

                        <i class="bi bi-briefcase text-success display-4"></i>

                        <h4 class="mt-3">
                            Job Roles
                        </h4>

                        <p>
                            Discover available job roles and requirements.
                        </p>

                    </div>

                </div>

            </div>

            <div class="col-md-4">

                <div class="card shadow-sm h-100">

                    <div class="card-body text-center">

                        <i class="bi bi-journal-bookmark-fill text-warning display-4"></i>

                        <h4 class="mt-3">
                            Specializations
                        </h4>

                        <p>
                            Learn the skills needed for each job role.
                        </p>

                    </div>

                </div>

            </div>

        </div>

    </div>

</section>

<!-- Latest Companies -->

<section class="py-5 bg-light">

    <div class="container">

        <div class="d-flex justify-content-between mb-4">

            <h2>Latest Companies</h2>

            <a href="<%= request.getContextPath()%>>/company/list"
                class="btn btn-outline-primary">

                View All

            </a>

        </div>

        <div class="row g-4">

            <div class="col-md-4">

                <div class="card">

                    <div class="card-body">

                        <h5>TCS</h5>

                        <p>Software Development</p>

                        <button class="btn btn-primary btn-sm">

                            View Details

                        </button>

                    </div>

                </div>

            </div>

            <div class="col-md-4">

                <div class="card">

                    <div class="card-body">

                        <h5>Infosys</h5>

                        <p>IT Services</p>

                        <button class="btn btn-primary btn-sm">

                            View Details

                        </button>

                    </div>

                </div>

            </div>

            <div class="col-md-4">

                <div class="card">

                    <div class="card-body">

                        <h5>Zoho</h5>

                        <p>Product Company</p>

                        <button class="btn btn-primary btn-sm">

                            View Details

                        </button>

                    </div>

                </div>

            </div>

        </div>

    </div>

</section>

<!-- Career Steps -->

<section class="py-5">

    <div class="container">

        <div class="text-center mb-5">

            <h2>Career Guidance Process</h2>

        </div>

        <div class="row text-center">

            <div class="col-md-3">

                <h1 class="text-primary">1</h1>

                <h5>Select Company</h5>

            </div>

            <div class="col-md-3">

                <h1 class="text-success">2</h1>

                <h5>Choose Job Role</h5>

            </div>

            <div class="col-md-3">

                <h1 class="text-warning">3</h1>

                <h5>View Skills</h5>

            </div>

            <div class="col-md-3">

                <h1 class="text-danger">4</h1>

                <h5>Start Learning</h5>

            </div>

        </div>

    </div>

</section>

<%@ include file="/includes/footer.jsp"%>