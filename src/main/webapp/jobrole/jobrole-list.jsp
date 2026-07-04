<%@ page contentType="text/html;charset=UTF-8"%>

<%@page import="java.util.List"%>
<%@page import="com.job.model.JobRoles"%>

<%@ include file="/includes/header.jsp"%>
<%@ include file="/includes/navbar.jsp"%>

<link rel="stylesheet"
      href="<%=request.getContextPath()%>/assets/css/admin.css">

<%
List<JobRoles> jobRoles =
        (List<JobRoles>) request.getAttribute("jobRoles");
%>

<div class="container-fluid">

    <div class="row">

        <!-- Sidebar -->
        <div class="col-md-2 p-0">
            <%@ include file="/includes/sidebar.jsp"%>
        </div>

        <!-- Main Content -->
        <div class="col-lg-10">

            <div class="container-fluid py-4">

                <!-- Page Header -->

                <div class="d-flex justify-content-between align-items-center flex-wrap gap-3 mb-4">

                    <div>

                        <h2 class="fw-bold mb-1">

                            <i class="bi bi-briefcase-fill text-primary"></i>

                            Job Roles

                        </h2>

                        <p class="text-muted mb-0">

                            Manage all available job roles.

                        </p>

                    </div>

                    <a href="<%=request.getContextPath()%>/jobrole/add"
                       class="btn btn-success px-4">

                        <i class="bi bi-plus-circle me-1"></i>

                        Add Job Role

                    </a>

                </div>

                <!-- Search -->

                <div class="card border-0 shadow-sm rounded-4 mb-4">

                    <div class="card-body p-3">

                        <div class="input-group">

                            <span class="input-group-text bg-white border-end-0">

                                <i class="bi bi-search"></i>

                            </span>

                            <input
                                    type="text"
                                    id="searchInput"
                                    class="form-control border-start-0"
                                    placeholder="Search by title, company, industry or location">

                        </div>

                    </div>

                </div>

                <!-- Table -->

                <div class="card border-0 shadow rounded-4">

                    <div class="card-body p-0">

                        <div class="table-responsive">

                            <table class="table table-hover align-middle mb-0"
                                   id="jobTable">

                                <thead class="table-primary">

                                <tr>

                                    <th width="8%">#</th>

                                    <th>Job Title</th>

                                    <th>Company</th>

                                    <th>Industry</th>

                                    <th>Location</th>

                                    <th class="text-center" width="18%">

                                        Actions

                                    </th>

                                </tr>

                                </thead>

                                <tbody>

                                <%
                                if(jobRoles != null && !jobRoles.isEmpty()){

                                    for(JobRoles jobRole : jobRoles){
                                %>

                                <tr>

                                    <td>

                                        <strong>

                                            <%=jobRoles.indexOf(jobRole)+1%>

                                        </strong>

                                    </td>

                                    <td>

                                        <strong>

                                            <%=jobRole.getTitle()%>

                                        </strong>

                                    </td>

                                    <td>

                                        <span class="badge rounded-pill bg-primary px-3 py-2">

                                            <%=jobRole.getCompanyName()%>

                                        </span>

                                    </td>

                                    <td>

                                        <%=jobRole.getIndustry()%>

                                    </td>

                                    <td>

                                        <span class="badge rounded-pill bg-secondary px-3 py-2">

                                            <%=jobRole.getLocation()%>

                                        </span>

                                    </td>

                                    <td>

                                        <div class="d-flex justify-content-center gap-2">

                                            <a href="<%=request.getContextPath()%>/jobrole/view?id=<%=jobRole.getId()%>"
                                               class="btn btn-sm btn-outline-primary"
                                               title="View">

                                                <i class="bi bi-eye-fill"></i>

                                            </a>

                                            <a href="<%=request.getContextPath()%>/jobrole/edit?id=<%=jobRole.getId()%>"
                                               class="btn btn-sm btn-outline-warning"
                                               title="Edit">

                                                <i class="bi bi-pencil-square"></i>

                                            </a>

                                            <a href="<%=request.getContextPath()%>/jobrole/delete?id=<%=jobRole.getId()%>"
                                               class="btn btn-sm btn-outline-danger"
                                               onclick="return confirm('Delete this Job Role?')"
                                               title="Delete">

                                                <i class="bi bi-trash-fill"></i>

                                            </a>

                                        </div>

                                    </td>

                                </tr>

                                <%
                                    }
                                }
                                else{
                                %>

                                <tr>

                                    <td colspan="6"
                                        class="text-center py-5 text-muted">

                                        <i class="bi bi-inbox display-6 d-block mb-3"></i>

                                        <h5>No Job Roles Found</h5>

                                        <p class="mb-0">

                                            Click <strong>Add Job Role</strong> to create your first job role.

                                        </p>

                                    </td>

                                </tr>

                                <%
                                }
                                %>

                                </tbody>

                            </table>

                        </div>

                    </div>

                </div>

            </div>

        </div>

    </div>

</div>

<script>

const searchInput = document.getElementById("searchInput");

searchInput.addEventListener("keyup", function () {

    let filter = this.value.toLowerCase();

    let rows = document.querySelectorAll("#jobTable tbody tr");

    rows.forEach(function (row) {

        let text = row.innerText.toLowerCase();

        row.style.display = text.includes(filter) ? "" : "none";

    });

});

</script>

<%@ include file="/includes/footer.jsp"%>