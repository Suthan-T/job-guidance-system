<%@page import="java.util.List"%>
<%@page import="com.job.model.Companies"%>

<%
List<Companies> companies =
(List<Companies>)request.getAttribute("companies");
%>

<%@ include file="/includes/header.jsp"%>
<%@ include file="/includes/navbar.jsp"%>
<link rel="stylesheet"
      href="<%= request.getContextPath() %>/assets/css/admin.css">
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

                <div class="d-flex justify-content-between align-items-center mb-4">

                    <div>

                        <h2 class="fw-bold mb-1">

                            <i class="bi bi-buildings"></i>

                            Company Management

                        </h2>

                        <p class="text-muted">

                            Manage all registered companies.

                        </p>

                    </div>

                    <a href="<%=request.getContextPath()%>/company/company-form.jsp"

                        class="btn btn-primary">

                        <i class="bi bi-plus-circle"></i>

                        Add Company

                    </a>

                </div>

                <!-- Search Card -->

                <div class="card mb-4">

                    <div class="card-body">

                        <div class="row align-items-center">

                            <div class="col-md-8">

                                <input
                                    type="text"
                                    class="form-control"
                                    placeholder="Search Company (UI Only)">

                            </div>

                            <div class="col-md-4 text-end">

                                <span class="badge bg-primary">

                                    Total Companies :

                                    <%=companies!=null ? companies.size() : 0%>

                                </span>

                            </div>

                        </div>

                    </div>

                </div>

                <!-- Company Table -->

                <div class="card">

                    <div class="card-header">

                        <h5 class="mb-0">

                            Company List

                        </h5>

                    </div>

                    <div class="table-responsive">

                        <table class="table table-hover align-middle">

                            <thead>

                            <tr>

                                <th width="70">

                                    ID

                                </th>

                                <th>

                                    Company

                                </th>

                                <th width="160">

                                    Website

                                </th>

                                <th width="180">

                                    Headquarters

                                </th>

                                <th width="150" class="text-center">

                                    Actions

                                </th>

                            </tr>

                            </thead>

                            <tbody>

<%

if(companies!=null && !companies.isEmpty()){

for(Companies c : companies){

%>

<tr>

<td>

<strong>

<%=c.getId()%>

</strong>

</td>

<td>

<div class="company-name">

<%=c.getName()%>

</div>

<div class="company-description">

<%

String desc=c.getDescription();

if(desc!=null){

if(desc.length()>55){

out.print(desc.substring(0,55)+"...");

}else{

out.print(desc);

}

}

%>

</div>

</td>

<td>

<a href="<%=c.getWebsite()%>"

target="_blank"

class="btn btn-outline-primary btn-sm px-3">

<i class="bi bi-globe"></i>

</a>

</td>

<td>

<span class="badge bg-secondary">

<i class="bi bi-geo-alt-fill"></i>

<%=c.getHeadquarters()%>

</span>

</td>

<td>

<div class="d-flex justify-content-center gap-2 company-actions">

<a

href="<%=request.getContextPath()%>/company/view?id=<%=c.getId()%>"

class="btn btn-info btn-sm"

title="View">

<i class="bi bi-eye"></i>

</a>

<a

href="<%=request.getContextPath()%>/company/edit?id=<%=c.getId()%>"

class="btn btn-warning btn-sm"

title="Edit">

<i class="bi bi-pencil"></i>

</a>

<a

href="<%=request.getContextPath()%>/company/delete?id=<%=c.getId()%>"

class="btn btn-danger btn-sm"

title="Delete"

onclick="return confirm('Delete this company?');">

<i class="bi bi-trash"></i>

</a>

</div>

</td>

</tr>

<%

}

}else{

%>

<tr>

<td colspan="5" class="text-center py-5">

<i class="bi bi-building display-4 text-secondary"></i>

<br><br>

<h5>

No Companies Found

</h5>

<p class="text-muted">

Click Add Company to create one.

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

<%@ include file="/includes/footer.jsp"%>