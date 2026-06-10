<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>

<html lang="es">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>
        FITISIL · Registrar Sesión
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
                    SESSION CREATION
                </span>

                <h1 class="atelier-page-title">
                    Registrar sesión
                </h1>

            </div>

        </section>

        <!-- FORM -->

        <section class="atelier-form-wrapper">

            <form action="sesiones"
                  method="POST"
                  class="atelier-form">

                <input type="hidden"
                       name="accion"
                       value="registrar">

                <!-- GRID -->

                <div class="atelier-form-grid">

                    <!-- NOMBRE -->

                    <div class="atelier-field atelier-field-full">

                        <label class="atelier-label">

                            Nombre de sesión

                        </label>

                        <input type="text"
                               name="nombreSesion"
                               class="atelier-input"
                               required>

                    </div>

                    <!-- ENTRENADOR -->

                    <div class="atelier-field atelier-field-full">

                        <label class="atelier-label">

                            Entrenador

                        </label>

                        <input type="text"
                               name="entrenador"
                               class="atelier-input"
                               required>

                    </div>

                    <!-- FECHA -->

                    <div class="atelier-field">

                        <label class="atelier-label">

                            Fecha

                        </label>

                        <input type="date"
                               name="fechaSesion"
                               class="atelier-input"
                               required>

                    </div>

                    <!-- HORA -->

                    <div class="atelier-field">

                        <label class="atelier-label">

                            Hora

                        </label>

                        <input type="time"
                               name="horaSesion"
                               class="atelier-input"
                               required>

                    </div>

                    <!-- CAPACIDAD -->

                    <div class="atelier-field">

                        <label class="atelier-label">

                            Capacidad

                        </label>

                        <input type="number"
                               name="capacidad"
                               class="atelier-input"
                               required>

                    </div>

                    <!-- ESTADO -->

                    <div class="atelier-field">

                        <label class="atelier-label">

                            Estado

                        </label>

                        <select name="estado"
                                class="atelier-select">

                            <option value="Disponible">

                                Disponible

                            </option>

                            <option value="No Disponible">

                                No Disponible

                            </option>

                        </select>

                    </div>

                </div>

                <!-- ACTIONS -->

                <div class="atelier-form-actions">

                    <a href="sesiones"
                       class="atelier-button atelier-button-secondary">

                        Volver

                    </a>

                    <button type="submit"
                            class="atelier-button atelier-button-primary">

                        Registrar Sesión

                    </button>

                </div>

            </form>

        </section>

    </main>

</body>

</html>