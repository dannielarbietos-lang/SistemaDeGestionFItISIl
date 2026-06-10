<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    request.setAttribute(
            "moduloActivo",
            "metricas");

    Long totalClientes =
            (Long) request.getAttribute("totalClientes");
    Long totalPlanes =
            (Long) request.getAttribute("totalPlanes");
    Long totalSesiones =
            (Long) request.getAttribute("totalSesiones");
    Long totalReservas =
            (Long) request.getAttribute("totalReservas");

    String reservasEstadoLabels =
            (String) request.getAttribute("reservasEstadoLabels");
    String reservasEstadoData =
            (String) request.getAttribute("reservasEstadoData");
    String clientesPlanLabels =
            (String) request.getAttribute("clientesPlanLabels");
    String clientesPlanData =
            (String) request.getAttribute("clientesPlanData");
    String sesionesEstadoLabels =
            (String) request.getAttribute("sesionesEstadoLabels");
    String sesionesEstadoData =
            (String) request.getAttribute("sesionesEstadoData");
%>

<!DOCTYPE html>

<html lang="es">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>
        FITISIL &middot; M&eacute;tricas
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

    <!-- BOOTSTRAP ICONS -->

    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <!-- APP CSS -->

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/app.css">

</head>

<body class="atelier-body">

    <!-- NAVBAR -->

    <jsp:include page="includes/navbar.jsp" />

    <!-- PAGE -->

    <main class="atelier-page">

        <!-- HEADER -->

        <section class="atelier-page-header">

            <div>

                <span class="atelier-eyebrow">
                    SYSTEM ANALYTICS
                </span>

                <h1 class="atelier-page-title">
                    M&eacute;tricas del Sistema
                </h1>

            </div>

            <a href="dashboard"
               class="atelier-button atelier-button-secondary">
                Volver
            </a>

        </section>

        <!-- KPI CARDS -->

        <section class="atelier-metrics-grid">

            <article class="atelier-kpi-card">

                <div class="atelier-kpi-icon">
                    <i class="bi bi-people"></i>
                </div>

                <div>

                    <span class="atelier-kpi-label">
                        Total de Clientes
                    </span>

                    <strong class="atelier-kpi-value">
                        <%= totalClientes != null ? totalClientes : 0 %>
                    </strong>

                </div>

            </article>

            <article class="atelier-kpi-card">

                <div class="atelier-kpi-icon">
                    <i class="bi bi-clipboard2-pulse"></i>
                </div>

                <div>

                    <span class="atelier-kpi-label">
                        Total de Planes
                    </span>

                    <strong class="atelier-kpi-value">
                        <%= totalPlanes != null ? totalPlanes : 0 %>
                    </strong>

                </div>

            </article>

            <article class="atelier-kpi-card">

                <div class="atelier-kpi-icon">
                    <i class="bi bi-calendar2-week"></i>
                </div>

                <div>

                    <span class="atelier-kpi-label">
                        Total de Sesiones
                    </span>

                    <strong class="atelier-kpi-value">
                        <%= totalSesiones != null ? totalSesiones : 0 %>
                    </strong>

                </div>

            </article>

            <article class="atelier-kpi-card">

                <div class="atelier-kpi-icon">
                    <i class="bi bi-bookmark-check"></i>
                </div>

                <div>

                    <span class="atelier-kpi-label">
                        Total de Reservas
                    </span>

                    <strong class="atelier-kpi-value">
                        <%= totalReservas != null ? totalReservas : 0 %>
                    </strong>

                </div>

            </article>

        </section>

        <!-- CHARTS -->

        <section class="atelier-chart-grid">

            <article class="atelier-chart-card">

                <div class="atelier-chart-header">

                    <div>

                        <span class="atelier-chart-eyebrow">
                            RESERVAS
                        </span>

                        <h2>
                            Reservas por estado
                        </h2>

                    </div>

                    <i class="bi bi-pie-chart"></i>

                </div>

                <div class="atelier-chart-canvas">
                    <canvas id="reservasEstadoChart"></canvas>
                </div>

            </article>

            <article class="atelier-chart-card">

                <div class="atelier-chart-header">

                    <div>

                        <span class="atelier-chart-eyebrow">
                            CLIENTES
                        </span>

                        <h2>
                            Clientes por plan
                        </h2>

                    </div>

                    <i class="bi bi-bar-chart"></i>

                </div>

                <div class="atelier-chart-canvas">
                    <canvas id="clientesPlanChart"></canvas>
                </div>

            </article>

            <article class="atelier-chart-card atelier-chart-card-wide">

                <div class="atelier-chart-header">

                    <div>

                        <span class="atelier-chart-eyebrow">
                            SESIONES
                        </span>

                        <h2>
                            Sesiones activas vs inactivas
                        </h2>

                    </div>

                    <i class="bi bi-activity"></i>

                </div>

                <div class="atelier-chart-canvas">
                    <canvas id="sesionesEstadoChart"></canvas>
                </div>

            </article>

        </section>

    </main>

    <!-- CHART JS -->

    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

    <script>
        const chartPalette = [
            '#9cff2e',
            '#ffc857',
            '#5cc8ff',
            '#ff7d7d',
            '#c792ea',
            '#8b949e'
        ];

        Chart.defaults.color = '#8b949e';
        Chart.defaults.borderColor = 'rgba(255,255,255,0.08)';
        Chart.defaults.font.family = 'Inter, sans-serif';

        new Chart(
                document.getElementById('reservasEstadoChart'),
                {
                    type: 'doughnut',
                    data: {
                        labels: <%= reservasEstadoLabels %>,
                        datasets: [{
                                data: <%= reservasEstadoData %>,
                                backgroundColor: chartPalette,
                                borderColor: '#111315',
                                borderWidth: 3
                            }]
                    },
                    options: {
                        responsive: true,
                        maintainAspectRatio: false,
                        plugins: {
                            legend: {
                                position: 'bottom'
                            }
                        }
                    }
                }
        );

        new Chart(
                document.getElementById('clientesPlanChart'),
                {
                    type: 'bar',
                    data: {
                        labels: <%= clientesPlanLabels %>,
                        datasets: [{
                                label: 'Clientes',
                                data: <%= clientesPlanData %>,
                                backgroundColor: 'rgba(156,255,46,0.62)',
                                borderColor: '#9cff2e',
                                borderWidth: 1,
                                borderRadius: 12
                            }]
                    },
                    options: {
                        responsive: true,
                        maintainAspectRatio: false,
                        scales: {
                            y: {
                                beginAtZero: true,
                                ticks: {
                                    precision: 0
                                }
                            },
                            x: {
                                grid: {
                                    display: false
                                }
                            }
                        },
                        plugins: {
                            legend: {
                                display: false
                            }
                        }
                    }
                }
        );

        new Chart(
                document.getElementById('sesionesEstadoChart'),
                {
                    type: 'polarArea',
                    data: {
                        labels: <%= sesionesEstadoLabels %>,
                        datasets: [{
                                data: <%= sesionesEstadoData %>,
                                backgroundColor: [
                                    'rgba(156,255,46,0.62)',
                                    'rgba(255,200,87,0.62)',
                                    'rgba(92,200,255,0.62)',
                                    'rgba(255,125,125,0.62)'
                                ],
                                borderColor: 'rgba(255,255,255,0.12)',
                                borderWidth: 1
                            }]
                    },
                    options: {
                        responsive: true,
                        maintainAspectRatio: false,
                        plugins: {
                            legend: {
                                position: 'bottom'
                            }
                        }
                    }
                }
        );
    </script>

</body>

</html>
