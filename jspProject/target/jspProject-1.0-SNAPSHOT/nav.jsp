<%@include file="link.jsp" %>

<nav class="navbar navbar-expand-lg navbar-light bg-white shadow">
    <div class="container">

        <a class="navbar-brand fw-bold text-dark" href="index.jsp">
            JSP CRUD
        </a>

        <button class="navbar-toggler" type="button"
                data-bs-toggle="collapse"
                data-bs-target="#navbarNav"
                aria-controls="navbarNav"
                aria-expanded="false"
                aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarNav">

            <ul class="navbar-nav ms-auto">

                <li class="nav-item">
                    <a class="nav-link text-dark" href="index.jsp">Home</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link text-dark" href="add.jsp">Add User</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link text-dark" href="userlist.jsp">View Users</a>
                </li>

            </ul>

        </div>

    </div>
</nav>