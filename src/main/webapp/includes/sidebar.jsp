<div class="sidebar d-flex flex-column">

    <!-- Sidebar Header -->

    <div class="sidebar-header">

        <h4>

            <i class="bi bi-speedometer2"></i>

            Admin Panel

        </h4>

    </div>

    <!-- Navigation -->

    <ul class="nav flex-column mt-3">

        <li class="nav-item">

            <a class="nav-link"

               href="<%=request.getContextPath()%>/admin/dashboard.jsp">

                <i class="bi bi-house-door"></i>

                Dashboard

            </a>

        </li>

        <li class="nav-item">

            <a class="nav-link"

               href="<%=request.getContextPath()%>/company/list">

                <i class="bi bi-buildings"></i>

                Companies

            </a>

        </li>

        <li class="nav-item">

            <a class="nav-link"

               href="<%=request.getContextPath()%>/jobrole/list">

                <i class="bi bi-briefcase"></i>

                Job Roles

            </a>

        </li>

        <li class="nav-item">

            <a class="nav-link"

               href="<%=request.getContextPath()%>/jobspecialization/list">

                <i class="bi bi-person-workspace"></i>

                Specializations

            </a>

        </li>

    </ul>

    <!-- Push Logout to Bottom -->

    <div class="mt-auto mb-3">

        <hr class="text-secondary">

        <a href="#"

           class="nav-link text-danger">

            <i class="bi bi-box-arrow-right"></i>

            Logout

        </a>

    </div>

</div>