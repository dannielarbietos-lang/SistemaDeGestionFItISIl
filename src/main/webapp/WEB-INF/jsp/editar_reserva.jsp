<%@page import="java.util.List"%>
<%@page import="modelo.Cliente"%>
<%@page import="modelo.Sesion"%>
<%@page import="modelo.Reserva"%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    request.setAttribute(
            "moduloActivo",
            "reservas");

    Reserva reserva =
            (Reserva) request.getAttribute(
                    "reserva");
%>

<!DOCTYPE html>

<html lang="es">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>
        FITISIL &middot; Editar Reserva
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
                    RESERVATION UPDATE
                </span>

                <h1 class="atelier-page-title">
                    Editar reserva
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
                       value="actualizar">

                <input type="hidden"
                       name="idReserva"
                       value="<%= reserva.getIdReserva()%>">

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

                                for (Cliente cliente
                                        : listaClientes) {

                            %>

                            <option
                                value="<%= cliente.getIdCliente()%>"
                                <%= reserva.getIdCliente()
                                        == cliente.getIdCliente()
                                        ? "selected"
                                        : ""%>>
                                <%= cliente.getNombre()%>
                                <%= cliente.getApellido()%>
                            </option>

                            <%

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

                                for (Sesion sesion
                                        : listaSesiones) {

                            %>

                            <option
                                value="<%= sesion.getIdSesion()%>"
                                <%= reserva.getIdSesion()
                                        == sesion.getIdSesion()
                                        ? "selected"
                                        : ""%>>
                                <%= sesion.getNombreSesion()%>
                            </option>

                            <%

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
                               value="<%= reserva.getFechaReserva()%>"
                               required>

                    </div>

                    <!-- ESTADO -->

                    <div class="atelier-field">

                        <label class="atelier-label">
                            Estado
                        </label>

                        <select name="estadoReserva"
                                class="atelier-select">

                            <option value="Pendiente"
                                <%= reserva.getEstadoReserva().equals("Pendiente")
                                        ? "selected"
                                        : ""%>>
                                Pendiente
                            </option>

                            <option value="Confirmada"
                                <%= reserva.getEstadoReserva().equals("Confirmada")
                                        ? "selected"
                                        : ""%>>
                                Confirmada
                            </option>

                            <option value="Cancelada"
                                <%= reserva.getEstadoReserva().equals("Cancelada")
                                        ? "selected"
                                        : ""%>>
                                Cancelada
                            </option>

                        </select>

                    </div>

                    <!-- OBSERVACION -->

                    <div class="atelier-field atelier-field-full">

                        <label class="atelier-label">
                            Observaci&oacute;n
                        </label>

                        <textarea
                            name="observacion"
                            class="atelier-textarea"
                            rows="5"><%= reserva.getObservacion()%></textarea>

                    </div>

                </div>

                <!-- ACTIONS -->

                <div class="atelier-form-actions">

                    <a href="reservas"
                       class="atelier-button atelier-button-secondary">
                        Volver
                    </a>

                    <button type="submit"
                            class="atelier-button atelier-button-secondary">
                        Actualizar Reserva
                    </button>

                </div>

            </form>

        </section>

    </main>

</body>

</html>
