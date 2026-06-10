<%@page import="modelo.Sesion"%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    Sesion sesion =
            (Sesion)
            request.getAttribute("sesion");
%>

<!DOCTYPE html>

<html lang="es">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>
        Editar Sesión
    </title>

    <!-- Bootstrap -->

    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css"
        rel="stylesheet">

</head>

<body class="bg-light">

    <!-- NAVBAR -->

   <jsp:include page="includes/navbar.jsp" />

        

    <!-- CONTENIDO -->

    <div class="container mt-5">

        <div class="row justify-content-center">

            <div class="col-md-8">

                <div class="card shadow">

                    <div class="card-header bg-warning">

                        <h3 class="mb-0">

                            Editar Sesión

                        </h3>

                    </div>

                    <div class="card-body">

                        <form action="sesiones"
                              method="POST">

                            <input type="hidden"
                                   name="accion"
                                   value="actualizar">

                            <input type="hidden"
                                   name="idSesion"
                                   value="<%= sesion.getIdSesion()%>">

                            <!-- NOMBRE -->

                            <div class="mb-3">

                                <label class="form-label">

                                    Nombre Sesión

                                </label>

                                <input type="text"
                                       name="nombreSesion"
                                       class="form-control"
                                       value="<%= sesion.getNombreSesion()%>"
                                       required>

                            </div>

                            <!-- ENTRENADOR -->

                            <div class="mb-3">

                                <label class="form-label">

                                    Entrenador

                                </label>

                                <input type="text"
                                       name="entrenador"
                                       class="form-control"
                                       value="<%= sesion.getEntrenador()%>"
                                       required>

                            </div>

                            <div class="row">

                                <!-- FECHA -->

                                <div class="col-md-4 mb-3">

                                    <label class="form-label">

                                        Fecha

                                    </label>

                                    <input type="date"
                                           name="fechaSesion"
                                           class="form-control"
                                           value="<%= sesion.getFechaSesion()%>"
                                           required>

                                </div>

                                <!-- HORA -->

                                <div class="col-md-4 mb-3">

                                    <label class="form-label">

                                        Hora

                                    </label>

                                    <input type="time"
                                           name="horaSesion"
                                           class="form-control"
                                           value="<%= sesion.getHoraSesion()%>"
                                           required>

                                </div>

                                <!-- CAPACIDAD -->

                                <div class="col-md-4 mb-3">

                                    <label class="form-label">

                                        Capacidad

                                    </label>

                                    <input type="number"
                                           name="capacidad"
                                           class="form-control"
                                           value="<%= sesion.getCapacidad()%>"
                                           required>

                                </div>

                            </div>

                            <!-- ESTADO -->

                            <div class="mb-3">

                                <label class="form-label">

                                    Estado

                                </label>

                                <select name="estado"
                                        class="form-select">

                                    <option value="Disponible"
                                        <%= sesion.getEstado().equals("Disponible")
                                                ? "selected"
                                                : ""%>>

                                        Disponible

                                    </option>

                                    <option value="No Disponible"
                                        <%= sesion.getEstado().equals("No Disponible")
                                                ? "selected"
                                                : ""%>>

                                        No Disponible

                                    </option>

                                </select>

                            </div>

                            <!-- BOTONES -->

                            <div class="d-flex
                                        justify-content-between">

                                <a href="sesiones"
                                   class="btn btn-secondary">

                                    Volver

                                </a>

                                <button type="submit"
                                        class="btn btn-warning">

                                    Actualizar Sesión

                                </button>

                            </div>

                        </form>

                    </div>

                </div>

            </div>

        </div>

    </div>

</body>

</html>