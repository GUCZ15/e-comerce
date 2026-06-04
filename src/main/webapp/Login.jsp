<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Quito Entregas | Login</title>
    <link rel="stylesheet" type="text/css" href="css/estilos.css">
</head>
<body>

    <header>
        <a href="index.jsp" style="text-decoration: none; ">
            <h1 style="color: blue" title="Volver al inicio">Quito<span style="color:red"> Entregas</span></h1> 
        </a>
    </header>

    <main>
        <form action="inicioSesion.jsp" method="post">
            <h2>Iniciar Sesión</h2>
            <label for="email">Correo Electrónico:</label>
            <input type="email" id="email" name="txtEmail" placeholder="correo@mail.com" required>

            <label for="password">Contraseña:</label>
            <input type="password" id="password" name="txtPassword"  required>

            <input type="submit" value="Ingresar">
            
            <p style="text-align: center; margin-top: 15px;">
                ¿No tienes cuenta? <a href="registro.jsp">Regístrate aquí</a>
            </p>
        </form>
    </main>

    <footer>
        <p>&copy; 2026 Francisco Urgiles</p>
    </footer>

</body>
</html>