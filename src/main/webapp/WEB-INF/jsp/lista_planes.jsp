<%@page import="java.util.List"%>
<%@page import="modelo.PlanEntrenamiento"%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    request.setAttribute(
            "moduloActivo",
            "planes");
%>

<!DOCTYPE html>

<html lang="es">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>
        FITISIL · Planes
    </title>

    <link rel="preconnect"
          href="https://fonts.googleapis.com">

    <link rel="preconnect"
          href="https://fonts.gstatic.com"
          crossorigin>

    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap"
          rel="stylesheet">

    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css"
        rel="stylesheet">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/app.css">

</head>

<body class="atelier-body">

    <jsp:include page="includes/navbar.jsp" />

    <main class="atelier-page">

        <section class="atelier-page-header">

            <div>

                <span class="atelier-eyebrow">
                    PLAN MANAGEMENT
                </span>

                <h1 class="atelier-page-title">
                    Gestión de planes
                </h1>

            </div>

            <a href="planes?accion=nuevo"
               class="atelier-button atelier-button-primary">

                Nuevo Plan

            </a>

        </section>

        <section class="atelier-table-wrapper">

            <div class="table-responsive">

                <table class="atelier-table">

                    <thead>

                        <tr>

                            <th>ID</th>
                            <th>Plan</th>
                            <th>Descripción</th>
                            <th>Duración</th>
                            <th>Precio</th>
                            <th>Estado</th>
                            <th>Acciones</th>

                        </tr>

                    </thead>

                    <tbody>

                        <%

                            List<PlanEntrenamiento> listaPlanes =
                                    (List<PlanEntrenamiento>)
                                    request.getAttribute(
                                            "listaPlanes");

                            if (listaPlanes != null) {

                                for (PlanEntrenamiento plan
                                        : listaPlanes) {

                        %>

                        <tr>

                            <td>

                                #<%= plan.getIdPlan()%>

                            </td>

                            <td class="atelier-strong">

                                <%= plan.getNombrePlan()%>

                            </td>

                            <td class="atelier-muted">

                                <%= plan.getDescripcion()%>

                            </td>

                            <td>

                                <span class="atelier-duration">

                                    <%= plan.getDuracionSemanas()%>
                                    semanas

                                </span>

                            </td>

                            <td class="atelier-price">

                                S/
                                <%= plan.getPrecio()%>

                            </td>

                            <td>

                                <span class="atelier-status">

                                    <%= plan.getEstado()%>

                                </span>

                            </td>

                            <td>

                                <div class="atelier-actions">

                                    <a href="planes?accion=editar&id=<%= plan.getIdPlan()%>"
                                       class="atelier-button atelier-button-secondary atelier-button-sm">

                                        Editar

                                    </a>

                                    <a href="planes?accion=eliminar&id=<%= plan.getIdPlan()%>"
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