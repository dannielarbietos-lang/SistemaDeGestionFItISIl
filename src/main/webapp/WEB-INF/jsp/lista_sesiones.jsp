<%@page import="java.util.List"%>
<%@page import="modelo.Sesion"%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    request.setAttribute(
            "moduloActivo",
            "sesiones");
%>

<!DOCTYPE html>

<html lang="es">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>
        FITISIL · Sesiones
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
                    SESSION MANAGEMENT
                </span>

                <h1 class="atelier-page-title">
                    Gestión de sesiones
                </h1>

            </div>

            <a href="sesiones?accion=nuevo"
               class="atelier-button atelier-button-primary">

                Nueva Sesión

            </a>

        </section>

        <!-- TABLE -->

        <section class="atelier-table-wrapper">

            <div class="table-responsive">

                <table class="atelier-table">

                    <thead>

                        <tr>

                            <th>ID</th>
                            <th>Sesión</th>
                            <th>Entrenador</th>
                            <th>Fecha</th>
                            <th>Hora</th>
                            <th>Capacidad</th>
                            <th>Estado</th>
                            <th>Acciones</th>

                        </tr>

                    </thead>

                    <tbody>

                        <%

                            List<Sesion> listaSesiones =
                                    (List<Sesion>)
                                    request.getAttribute(
                                            "listaSesiones");

                            if (listaSesiones != null) {

                                for (Sesion sesion
                                        : listaSesiones) {

                        %>

                        <tr>

                            <td>
                                #<%= sesion.getIdSesion()%>
                            </td>

                            <td class="atelier-strong">

                                <%= sesion.getNombreSesion()%>

                            </td>

                            <td>

                                <%= sesion.getEntrenador()%>

                            </td>

                            <td class="atelier-date">

                                <%= sesion.getFechaSesion()%>

                            </td>

                            <td class="atelier-time">

                                <%= sesion.getHoraSesion()%>

                            </td>

                            <td>

                                <span class="atelier-capacity">

                                    <%= sesion.getCapacidad()%> plazas

                                </span>

                            </td>

                            <td>

                                <span class="atelier-status">

                                    <%= sesion.getEstado()%>

                                </span>

                            </td>

                            <td>

                                <div class="atelier-actions">

                                    <a href="sesiones?accion=editar&id=<%= sesion.getIdSesion()%>"
                                       class="atelier-button atelier-button-secondary atelier-button-sm">

                                        Editar

                                    </a>

                                    <a href="sesiones?accion=eliminar&id=<%= sesion.getIdSesion()%>"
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