<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
    <div class="container">
        <a class="navbar-brand fw-bold" href="<%=request.getContextPath() %>/index.jsp">
            <i class="bi bi-mortarboard-fill"></i> Job Guidance System
        </a>

        <button class="navbar-toggler" data-bs-toggle="collapse" data-bs-target="#navbar">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbar">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item">
                    <a class="nav-link active" href="<%=request.getContextPath() %>/index.jsp">
                        Home
                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="<%=request.getContextPath() %>/company/list">
                        Companies
                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link"  href="<%=request.getContextPath() %>/jobrole/list">
                        Job Roles
                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="<%=request.getContextPath() %>/auth/login.jsp">
                        Admin Login
                    </a>
                </li>
            </ul>
        </div>
    </div>
</nav>