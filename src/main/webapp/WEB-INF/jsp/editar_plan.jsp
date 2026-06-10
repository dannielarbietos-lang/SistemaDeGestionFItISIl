<%@page import="modelo.PlanEntrenamiento"%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    request.setAttribute(
            "moduloActivo",
            "planes");

    PlanEntrenamiento plan =
            (PlanEntrenamiento)
            request.getAttribute("plan");
%>

<!DOCTYPE html>

<html lang="es">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>
        FITISIL &middot; Editar Plan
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
                    PLAN UPDATE
                </span>

                <h1 class="atelier-page-title">
                    Editar plan
                </h1>

            </div>

        </section>

        <!-- FORM -->

        <section class="atelier-form-wrapper">

            <form action="planes"
                  method="POST"
                  class="atelier-form">

                <input type="hidden"
                       name="accion"
                       value="actualizar">

                <input type="hidden"
                       name="idPlan"
                       value="<%= plan.getIdPlan()%>">

                <div class="atelier-form-grid">

                    <!-- NOMBRE PLAN -->

                    <div class="atelier-field atelier-field-full">

                        <label class="atelier-label">
                            Nombre Plan
                        </label>

                        <input type="text"
                               name="nombrePlan"
                               class="atelier-input"
                               value="<%= plan.getNombrePlan()%>"
                               required>

                    </div>

                    <!-- DESCRIPCION -->

                    <div class="atelier-field atelier-field-full">

                        <label class="atelier-label">
                            Descripci&oacute;n
                        </label>

                        <textarea name="descripcion"
                                  class="atelier-textarea"
                                  rows="4"><%= plan.getDescripcion()%></textarea>

                    </div>

                    <!-- DURACION -->

                    <div class="atelier-field">

                        <label class="atelier-label">
                            Duraci&oacute;n Semanas
                        </label>

                        <input type="number"
                               name="duracionSemanas"
                               class="atelier-input"
                               value="<%= plan.getDuracionSemanas()%>"
                               required>

                    </div>

                    <!-- PRECIO -->

                    <div class="atelier-field">

                        <label class="atelier-label">
                            Precio
                        </label>

                        <input type="number"
                               step="0.01"
                               name="precio"
                               class="atelier-input"
                               value="<%= plan.getPrecio()%>"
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
                                <%= plan.getEstado().equals("Activo")
                                        ? "selected"
                                        : ""%>>
                                Activo
                            </option>

                            <option value="Inactivo"
                                <%= plan.getEstado().equals("Inactivo")
                                        ? "selected"
                                        : ""%>>
                                Inactivo
                            </option>

                        </select>

                    </div>

                </div>

                <!-- ACTIONS -->

                <div class="atelier-form-actions">

                    <a href="planes"
                       class="atelier-button atelier-button-secondary">
                        Volver
                    </a>

                    <button type="submit"
                            class="atelier-button atelier-button-secondary">
                        Actualizar Plan
                    </button>

                </div>

            </form>

        </section>

    </main>

</body>

</html>
