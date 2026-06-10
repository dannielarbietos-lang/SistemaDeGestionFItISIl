<%@page import="java.util.List"%>
<%@page import="modelo.Cliente"%>
<%@page import="modelo.PlanEntrenamiento"%>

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
        FITISIL · Editar Cliente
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

                <span class="atelier-eyebrow atelier-warning">
                    CLIENT UPDATE
                </span>

                <h1 class="atelier-page-title">
                    Editar cliente
                </h1>

            </div>

        </section>

        <!-- FORM -->

        <section class="atelier-form-wrapper">

            <form action="clientes"
                  method="POST"
                  class="atelier-form">

                <input type="hidden"
                       name="accion"
                       value="actualizar">

                <input type="hidden"
                       name="idCliente"
                       value="<%= cliente.getIdCliente()%>">

                <!-- GRID -->

                <div class="atelier-form-grid">

                    <!-- NOMBRE -->

                    <div class="atelier-field">

                        <label class="atelier-label">

                            Nombre

                        </label>

                        <input type="text"
                               name="nombre"
                               class="atelier-input"
                               value="<%= cliente.getNombre()%>"
                               required>

                    </div>

                    <!-- APELLIDO -->

                    <div class="atelier-field">

                        <label class="atelier-label">

                            Apellido

                        </label>

                        <input type="text"
                               name="apellido"
                               class="atelier-input"
                               value="<%= cliente.getApellido()%>"
                               required>

                    </div>

                    <!-- CORREO -->

                    <div class="atelier-field atelier-field-full">

                        <label class="atelier-label">

                            Correo electrónico

                        </label>

                        <input type="email"
                               name="correo"
                               class="atelier-input"
                               value="<%= cliente.getCorreo()%>"
                               required>

                    </div>

                    <!-- TELEFONO -->

                    <div class="atelier-field">

                        <label class="atelier-label">

                            Teléfono

                        </label>

                        <input type="text"
                               name="telefono"
                               class="atelier-input"
                               value="<%= cliente.getTelefono()%>"
                               required>

                    </div>

                    <!-- FECHA -->

                    <div class="atelier-field">

                        <label class="atelier-label">

                            Fecha de registro

                        </label>

                        <input type="date"
                               name="fechaRegistro"
                               class="atelier-input"
                               value="<%= cliente.getFechaRegistro()%>"
                               required>

                    </div>

                    <!-- ESTADO -->

                    <div class="atelier-field">

                        <label class="atelier-label">

                            Estado

                        </label>

                        <select name="estado"
                                class="atelier-select">

                            <option value="Activo"
                                <%= cliente.getEstado().equals("Activo")
                                        ? "selected"
                                        : ""%>>

                                Activo

                            </option>

                            <option value="Inactivo"
                                <%= cliente.getEstado().equals("Inactivo")
                                        ? "selected"
                                        : ""%>>

                                Inactivo

                            </option>

                        </select>

                    </div>

                    <!-- PLAN -->

                    <div class="atelier-field">

                        <label class="atelier-label">

                            Plan de entrenamiento

                        </label>

                        <select name="idPlan"
                                class="atelier-select">

                            <%

                                List<PlanEntrenamiento> listaPlanes =
                                        (List<PlanEntrenamiento>)
                                        request.getAttribute(
                                                "listaPlanes");

                                if (listaPlanes != null) {

                                    for (PlanEntrenamiento plan
                                            : listaPlanes) {

                            %>

                            <option value="<%= plan.getIdPlan()%>"

                                <%= cliente.getIdPlan()
                                        == plan.getIdPlan()
                                        ? "selected"
                                        : ""%>>

                                <%= plan.getNombrePlan()%>

                            </option>

                            <%

                                    }

                                }

                            %>

                        </select>

                    </div>

                </div>

                <!-- ACTIONS -->

                <div class="atelier-form-actions">

                    <a href="clientes"
                       class="atelier-button atelier-button-secondary">

                        Volver

                    </a>

                    <button type="submit"
                            class="atelier-button atelier-button-warning">

                        Actualizar Cliente

                    </button>

                </div>

            </form>

        </section>

    </main>

</body>

</html>