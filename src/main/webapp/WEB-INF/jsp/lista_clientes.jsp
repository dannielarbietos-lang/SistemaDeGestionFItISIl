<%@page import="java.util.List"%>
<%@page import="modelo.Cliente"%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    request.setAttribute(
            "moduloActivo",
            "clientes");
%>

<!DOCTYPE html>

<html lang="es">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>
        FITISIL · Clientes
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
                    CLIENT MANAGEMENT
                </span>

                <h1 class="atelier-page-title">
                    Gestión de clientes
                </h1>

            </div>

            <a href="clientes?accion=nuevo"
               class="atelier-button atelier-button-primary">

                Nuevo Cliente

            </a>

        </section>

        <!-- TABLE CONTAINER -->

        <section class="atelier-table-wrapper">

            <div class="table-responsive">

                <table class="atelier-table">

                    <thead>

                        <tr>

                            <th>ID</th>
                            <th>Nombre</th>
                            <th>Apellido</th>
                            <th>Correo</th>
                            <th>Teléfono</th>
                            <th>Registro</th>
                            <th>Estado</th>
                            <th>Plan</th>
                            <th>Acciones</th>

                        </tr>

                    </thead>

                    <tbody>

                        <%

                            List<Cliente> listaClientes =
                                    (List<Cliente>)
                                    request.getAttribute(
                                            "listaClientes");

                            if (listaClientes != null) {

                                for (Cliente cliente
                                        : listaClientes) {

                        %>

                        <tr>

                            <td>
                                #<%= cliente.getIdCliente()%>
                            </td>

                            <td>
                                <%= cliente.getNombre()%>
                            </td>

                            <td>
                                <%= cliente.getApellido()%>
                            </td>

                            <td>
                                <%= cliente.getCorreo()%>
                            </td>

                            <td>
                                <%= cliente.getTelefono()%>
                            </td>

                            <td>
                                <%= cliente.getFechaRegistro()%>
                            </td>

                            <td>

                                <span class="atelier-status">

                                    <%= cliente.getEstado()%>

                                </span>

                            </td>

                            <td>
                                <%= cliente.getNombrePlan()%>
                            </td>

                            <td>

                                <div class="atelier-actions">

                                    <a href="clientes?accion=editar&id=<%= cliente.getIdCliente()%>"
                                       class="atelier-button atelier-button-secondary atelier-button-sm">

                                        Editar

                                    </a>

                                    <a href="clientes?accion=eliminar&id=<%= cliente.getIdCliente()%>"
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