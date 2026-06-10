<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    String modulo =
            (String)
            request.getAttribute(
                    "moduloActivo");

    if (modulo == null) {

        modulo = "";

    }
%>

<nav class="atelier-navbar navbar navbar-expand-lg">

    <div class="container-fluid atelier-container">

        <!-- BRAND -->

        <a class="atelier-brand"
           href="dashboard">

            FITISIL

        </a>

        <!-- MOBILE TOGGLER -->

        <button class="navbar-toggler atelier-toggler"
                type="button"
                data-bs-toggle="collapse"
                data-bs-target="#navbarNav"
                aria-controls="navbarNav"
                aria-expanded="false"
                aria-label="Toggle navigation">

            <span class="navbar-toggler-icon"></span>

        </button>

        <!-- NAVIGATION -->

        <div class="collapse navbar-collapse"
             id="navbarNav">

            <ul class="navbar-nav ms-auto atelier-nav">

                <!-- DASHBOARD -->

                <li class="nav-item">

                    <a class="nav-link atelier-link
                       <%= modulo.equals("dashboard")
                           ? "atelier-link-active"
                           : "" %>"
                       href="dashboard">

                        Dashboard

                    </a>

                </li>

                <!-- CLIENTES -->

                <li class="nav-item">

                    <a class="nav-link atelier-link
                       <%= modulo.equals("clientes")
                           ? "atelier-link-active"
                           : "" %>"
                       href="clientes">

                        Clientes

                    </a>

                </li>

                <!-- SESIONES -->

                <li class="nav-item">

                    <a class="nav-link atelier-link
                       <%= modulo.equals("sesiones")
                           ? "atelier-link-active"
                           : "" %>"
                       href="sesiones">

                        Sesiones

                    </a>

                </li>

                <!-- RESERVAS -->

                <li class="nav-item">

                    <a class="nav-link atelier-link
                       <%= modulo.equals("reservas")
                           ? "atelier-link-active"
                           : "" %>"
                       href="reservas">

                        Reservas

                    </a>

                </li>

                <!-- PLANES -->

                <li class="nav-item">

                    <a class="nav-link atelier-link
                       <%= modulo.equals("planes")
                           ? "atelier-link-active"
                           : "" %>"
                       href="planes">

                        Planes

                    </a>

                </li>

                <!-- METRICAS -->

                <li class="nav-item">

                    <a class="nav-link atelier-link
                       <%= modulo.equals("metricas")
                           ? "atelier-link-active"
                           : "" %>"
                       href="metricas">

                        Métricas

                    </a>

                </li>

            </ul>

        </div>

    </div>

</nav>