<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    request.setAttribute(
            "moduloActivo",
            "dashboard");
%>

<!DOCTYPE html>

<html lang="es">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>
        FITISIL · Dashboard
    </title>

    <!-- GOOGLE FONTS -->

    <link rel="preconnect"
          href="https://fonts.googleapis.com">

    <link rel="preconnect"
          href="https://fonts.gstatic.com"
          crossorigin>

    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap"
          rel="stylesheet">

    <!-- BOOTSTRAP -->

    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css"
        rel="stylesheet">

    <!-- APP CSS -->

<link rel="stylesheet"
      href="${pageContext.request.contextPath}/assets/css/app.css">

</head>

<body class="atelier-body">

    <!-- NAVBAR -->

    <jsp:include page="includes/navbar.jsp" />

    <!-- MAIN -->

    <main class="atelier-dashboard">

        <section class="atelier-hero">

            <div class="atelier-hero-copy">

                <span class="atelier-eyebrow">
                    FITISIL MANAGEMENT
                </span>

                <h1 class="atelier-title">
                    Centro de control operativo.
                </h1>

                <p class="atelier-subtitle">
                    Administración de clientes, sesiones,
                    reservas y planes desde una interfaz
                    diseñada para velocidad y claridad.
                </p>

            </div>

        </section>

        <!-- GRID -->

        <section class="atelier-grid container-fluid">

            <div class="row g-4">

                <!-- CLIENTES -->

                <div class="col-12 col-md-6 col-xl-3">

                    <a href="clientes"
                       class="atelier-card">

                        <div class="atelier-card-top">

                            <span class="atelier-card-index">
                                01
                            </span>

                        </div>

                        <div class="atelier-card-content">

                            <h2>
                                Clientes
                            </h2>

                            <p>
                                Gestión integral de usuarios,
                                membresías y seguimiento.
                            </p>

                        </div>

                    </a>

                </div>

                <!-- SESIONES -->

                <div class="col-12 col-md-6 col-xl-3">

                    <a href="sesiones"
                       class="atelier-card">

                        <div class="atelier-card-top">

                            <span class="atelier-card-index">
                                02
                            </span>

                        </div>

                        <div class="atelier-card-content">

                            <h2>
                                Sesiones
                            </h2>

                            <p>
                                Organización de horarios,
                                disponibilidad y capacidad.
                            </p>

                        </div>

                    </a>

                </div>

                <!-- RESERVAS -->

                <div class="col-12 col-md-6 col-xl-3">

                    <a href="reservas"
                       class="atelier-card">

                        <div class="atelier-card-top">

                            <span class="atelier-card-index">
                                03
                            </span>

                        </div>

                        <div class="atelier-card-content">

                            <h2>
                                Reservas
                            </h2>

                            <p>
                                Control de asistencia y flujo
                                operativo de clientes.
                            </p>

                        </div>

                    </a>

                </div>

                <!-- PLANES -->

                <div class="col-12 col-md-6 col-xl-3">

                    <a href="planes"
                       class="atelier-card">

                        <div class="atelier-card-top">

                            <span class="atelier-card-index">
                                04
                            </span>

                        </div>

                        <div class="atelier-card-content">

                            <h2>
                                Planes
                            </h2>

                            <p>
                                Configuración de programas y
                                estructuras de entrenamiento.
                            </p>

                        </div>

                    </a>

                </div>

                <!-- METRICAS -->

                <div class="col-12 col-md-6 col-xl-3">

                    <a href="metricas"
                       class="atelier-card">

                        <div class="atelier-card-top">

                            <span class="atelier-card-index">
                                05
                            </span>

                        </div>

                        <div class="atelier-card-content">

                            <h2>
                                M&eacute;tricas del Sistema
                            </h2>

                            <p>
                                Indicadores, KPIs y estad&iacute;sticas
                                operativas en tiempo real.
                            </p>

                        </div>

                    </a>

                </div>

            </div>

        </section>

    </main>

    <!-- BOOTSTRAP JS -->

    <script
        src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js">
    </script>

</body>

</html>
