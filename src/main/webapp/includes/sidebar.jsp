<div class="sidebar bg-dark p-3">

    <h4 class="text-white">

       <i class="bi bi-person-workspace"></i> Admin Panel

    </h4>

    <hr class="text-secondary">

    <ul class="nav flex-column">

        <li class="nav-item">

            <a class="nav-link"

               href="<%= request.getContextPath() %>/admin/dashboard.jsp">

                <i class="bi bi-speedometer2"></i>

                Dashboard

            </a>

        </li>

        <li class="nav-item">

            <a class="nav-link"

               href="<%= request.getContextPath() %>/company/list">

                <i class="bi bi-building"></i>

                Companies

            </a>

        </li>

        <li class="nav-item">

            <a class="nav-link"

               href="<%= request.getContextPath() %>/jobrole/list">

                <i class="bi bi-briefcase"></i>

                Job Roles

            </a>

        </li>

        <li class="nav-item">

            <a class="nav-link"

               href="<%= request.getContextPath() %>/jobspecialization/list">

                <i class="bi bi-journal-bookmark"></i>

                Specializations

            </a>

        </li>

        <li class="nav-item">

            <a class="nav-link"

               href="#">

                <i class="bi bi-box-arrow-right"></i>

                Logout

            </a>

        </li>

    </ul>

</div>