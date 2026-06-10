<%@page import="java.util.List"%>

<%@page import="modelo.Cliente"%>
<%@page import="modelo.Sesion"%>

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
        FITISIL &middot; Registrar Reserva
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
                    RESERVATION REGISTRATION
                </span>

                <h1 class="atelier-page-title">
                    Registrar reserva
                </h1>

            </div>

        </section>

        <!-- FORM -->

        <section class="atelier-form-wrapper">

            <form action="reservas"
                  method="POST"
                  class="atelier-form">

                <input type="hidden"
                       name="accion"
                       value="registrar">

                <div class="atelier-form-grid">

                    <!-- CLIENTE -->

                    <div class="atelier-field">

                        <label class="atelier-label">
                            Cliente
                        </label>

                        <select name="idCliente"
                                class="atelier-select">

                            <%

                                List<Cliente> listaClientes =
                                        (List<Cliente>)
                                        request.getAttribute(
                                                "listaClientes");

                                if (listaClientes != null) {

                                    for (Cliente cliente
                                            : listaClientes) {

                            %>

                            <option value="<%= cliente.getIdCliente()%>">
                                <%= cliente.getNombre()%>
                                <%= cliente.getApellido()%>
                            </option>

                            <%

                                    }

                                }

                            %>

                        </select>

                    </div>

                    <!-- SESION -->

                    <div class="atelier-field">

                        <label class="atelier-label">
                            Sesi&oacute;n
                        </label>

                        <select name="idSesion"
                                class="atelier-select">

                            <%

                                List<Sesion> listaSesiones =
                                        (List<Sesion>)
                                        request.getAttribute(
                                                "listaSesiones");

                                if (listaSesiones != null) {

                                    for (Sesion sesion
                                            : listaSesiones) {

                            %>

                            <option value="<%= sesion.getIdSesion()%>">
                                <%= sesion.getNombreSesion()%>
                            </option>

                            <%

                                    }

                                }

                            %>

                        </select>

                    </div>

                    <!-- FECHA -->

                    <div class="atelier-field">

                        <label class="atelier-label">
                            Fecha Reserva
                        </label>

                        <input type="date"
                               name="fechaReserva"
                               class="atelier-input"
                               required>

                    </div>

                    <!-- ESTADO -->

                    <div class="atelier-field">

                        <label class="atelier-label">
                            Estado
                        </label>

                        <select name="estadoReserva"
                                class="atelier-select">

                            <option value="Pendiente">
                                Pendiente
                            </option>

                            <option value="Confirmada">
                                Confirmada
                            </option>

                            <option value="Cancelada">
                                Cancelada
                            </option>

                        </select>

                    </div>

                    <!-- OBSERVACION -->

                    <div class="atelier-field atelier-field-full">

                        <label class="atelier-label">
                            Observaci&oacute;n
                        </label>

                        <textarea name="observacion"
                                  class="atelier-textarea"
                                  rows="5"></textarea>

                    </div>

                </div>

                <!-- ACTIONS -->

                <div class="atelier-form-actions">

                    <a href="reservas"
                       class="atelier-button atelier-button-secondary">
                        Volver
                    </a>

                    <button type="submit"
                            class="atelier-button atelier-button-primary">
                        Registrar Reserva
                    </button>

                </div>

            </form>

        </section>

    </main>

</body>

</html>
