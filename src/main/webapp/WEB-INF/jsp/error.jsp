<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>

<html lang="es">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>
        FITISIL · Error
    </title>

    <!-- GOOGLE FONTS -->

    <link rel="preconnect"
          href="https://fonts.googleapis.com">

    <link rel="preconnect"
          href="https://fonts.gstatic.com"
          crossorigin>

    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap"
          rel="stylesheet">

    <!-- APP CSS -->

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/app.css">

</head>

<body class="atelier-body">

    <main class="atelier-error-page">

        <div class="atelier-error-box">

            <span class="atelier-error-code">
                SYSTEM ERROR
            </span>

            <h1 class="atelier-error-title">
                Algo interrumpió el flujo operativo.
            </h1>

            <p class="atelier-error-description">

                Ocurrió un error inesperado dentro del sistema.
                Verifica la operación realizada o vuelve al
                panel principal para continuar trabajando.

            </p>

            <div class="atelier-error-actions">

                <a href="dashboard"
                   class="atelier-button atelier-button-primary">

                    Ir al Dashboard

                </a>

                <a href="clientes"
                   class="atelier-button atelier-button-secondary">

                    Volver a Clientes

                </a>

            </div>

        </div>

    </main>

</body>

</html>