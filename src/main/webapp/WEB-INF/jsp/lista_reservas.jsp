<%@page import="java.util.List"%>
<%@page import="modelo.Reserva"%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    request.setAttribute(
            "moduloActivo",
            "reservas");
%>

<!DOCTYPE html>

<html lang="es">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>
        FITISIL · Reservas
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

    <!-- PAGE -->

    <main class="atelier-page">

        <!-- HEADER -->

        <section class="atelier-page-header">

            <div>

                <span class="atelier-eyebrow">
                    RESERVATION MANAGEMENT
                </span>

                <h1 class="atelier-page-title">
                    Gestión de reservas
                </h1>

            </div>

            <a href="reservas?accion=nuevo"
               class="atelier-button atelier-button-primary">

                Nueva Reserva

            </a>

        </section>

        <!-- TABLE -->

        <section class="atelier-table-wrapper">

            <div class="table-responsive">

                <table class="atelier-table">

                    <thead>

                        <tr>

                            <th>ID</th>
                            <th>Cliente</th>
                            <th>Sesión</th>
                            <th>Fecha</th>
                            <th>Estado</th>
                            <th>Observación</th>
                            <th>Acciones</th>

                        </tr>

                    </thead>

                    <tbody>

                        <%

                            List<Reserva> listaReservas =
                                    (List<Reserva>)
                                    request.getAttribute(
                                            "listaReservas");

                            if (listaReservas != null) {

                                for (Reserva reserva
                                        : listaReservas) {

                        %>

                        <tr>

                            <td>
                                #<%= reserva.getIdReserva()%>
                            </td>

                            <td class="atelier-strong">

                                <%= reserva.getNombreCliente()%>

                            </td>

                            <td>

                                <%= reserva.getNombreSesion()%>

                            </td>

                            <td class="atelier-date">

                                <%= reserva.getFechaReserva()%>

                            </td>

                            <td>

                                <span class="atelier-status">

                                    <%= reserva.getEstadoReserva()%>

                                </span>

                            </td>

                            <td class="atelier-muted">

                                <%= reserva.getObservacion()%>

                            </td>

                            <td>

                                <div class="atelier-actions">

    <a href="reservas?accion=editar&id=<%= reserva.getIdReserva()%>"
       class="atelier-button atelier-button-secondary atelier-button-sm">

        Editar

    </a>

    <a href="reservas?accion=eliminar&id=<%= reserva.getIdReserva()%>"
       class="atelier-button atelier-button-danger atelier-button-sm">

        Eliminar

    </a>

</div>

                            </td>

                        </tr>

                        <%

                                }

                            }

                        %>

                    </tbody>

                </table>

            </div>

        </section>

    </main>

</body>

</html>