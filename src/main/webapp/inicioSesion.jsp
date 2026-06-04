<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Bienvenido | Quito Entregas</title>
    <link rel="stylesheet" type="text/css" href="css/estilos.css">
</head>
<body>
    <header>
        <h1 style="color: blue">Quito<span style="color:red"> Entregas</span></h1>
    </header>

    <main>
        <div style="text-align: center; padding: 50px;">
            <h2>¡Bienvenido al Sistema!</h2>
            <% 
                // Capturamos los datos enviados por el formulario usando el atributo 'name'
                String email = request.getParameter("txtEmail"); 
            %>
            <p>Has iniciado sesión exitosamente con el correo: <strong><%= email %></strong></p>
            <br>
            <a href="index.jsp" class="btn-regreso">Volver al Inicio</a>
        </div>
    </main>

    <footer>
        <p>&copy; 2026 Francisco Urgiles</p>
    </footer>
</body>
</html>