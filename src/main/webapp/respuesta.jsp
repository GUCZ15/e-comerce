<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.time.LocalDate" %>
<%@ page import="java.time.Period" %>
<%@ page import="com.productos.seguridad.Usuario" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Resumen de Registro | Quito Entregas</title>
    <link rel="stylesheet" type="text/css" href="css/estilos.css">
</head>
<body>
    <header>
        <h1 style="color: blue">Quito<span style="color: red"> Entregas</span></h1>
    </header>

    <main>
        <div style="max-width: 600px; margin: 0 auto; padding: 20px; background: #fff; border-radius: 8px; box-shadow: 0 4px 10px rgba(0,0,0,0.1);">
            <h2 style="text-align: center; color: #2c3e50;">Resumen del Registro</h2>
            <hr><br>

            <%
                // 1. Captura de datos del formulario
                String cedula = request.getParameter("txtCedula");
                String nombre = request.getParameter("txtNombre");
                String mesNacString = request.getParameter("txtMesNac"); 
                String estadoCivil = request.getParameter("selEstado");
                String sector = request.getParameter("radSector");
                String colorFavorito = request.getParameter("txtColor");
                String correo = request.getParameter("txtEmail"); 
                String clave = request.getParameter("txtClave");

                // 2. Lógica para determinar la Provincia
                String provincia = "Desconocida";
                if (cedula != null && cedula.length() >= 2) {
                    int digitos = Integer.parseInt(cedula.substring(0, 2));
                    switch (digitos) {
                        case 17: provincia = "Pichincha"; break;
                        case 9:  provincia = "Guayas"; break;
                        case 1:  provincia = "Azuay"; break;
                        case 10: provincia = "Imbabura"; break;
                        case 18: provincia = "Tungurahua"; break;
                        case 13: provincia = "Manabí"; break;
                        case 30: provincia = "Exterior"; break;
                        default: provincia = "Otra Provincia (" + digitos + ")"; break;
                    }
                }

                // 3. Lógica para calcular la Edad
                int edad = 0;
                if (mesNacString != null && !mesNacString.isEmpty()) {
                    int anioNac = Integer.parseInt(mesNacString.substring(0, 4));
                    int mesNac = Integer.parseInt(mesNacString.substring(5, 7));
                    LocalDate fechaNac = LocalDate.of(anioNac, mesNac, 1);
                    edad = Period.between(fechaNac, LocalDate.now()).getYears();
                }

                // 4. PERSISTENCIA EN BASE DE DATOS
                String mensajeBD = "";
                if (nombre != null && cedula != null) {
                    Usuario nuevoUsuario = new Usuario(); 
                    
                    // CORRECCIÓN: Usar 'nombre' (capturado arriba), no 'name'
                    nuevoUsuario.setName(nombre); 
                    nuevoUsuario.setCedula(cedula);
                    nuevoUsuario.setCorreo(correo);
                    nuevoUsuario.setClave(clave);
                    
                    // Se asigna perfil de cliente (valor 2)
                    nuevoUsuario.setPerfil(2); 

                    int idEstado = 2; // Soltero por defecto
                    if ("casado".equals(estadoCivil)) idEstado = 1;
                    else if ("divorciado".equals(estadoCivil)) idEstado = 3;
                    else if ("viudo".equals(estadoCivil)) idEstado = 4;
                    
                    nuevoUsuario.setEstadoCivil(idEstado);

                    // Ejecución del INSERT en Oracle/Postgres
                    mensajeBD = nuevoUsuario.insertarCliente();
                }
            %>

            <!-- Notificación del estado de la Base de Datos -->
            <% if (mensajeBD != null && !mensajeBD.isEmpty()) { %>
                <div style="padding: 10px; margin-bottom: 20px; text-align: center; border-radius: 5px; 
                    background-color: <%= mensajeBD.contains("correcta") ? "#d4edda" : "#f8d7da" %>; 
                    color: <%= mensajeBD.contains("correcta") ? "#155724" : "#721c24" %>; border: 1px solid;">
                    <strong>Resultado:</strong> <%= mensajeBD %>
                </div>
            <% } %>

            <p><strong>Nombre:</strong> <%= nombre %></p>
            <p><strong>Cédula:</strong> <%= cedula %></p>
            <p><strong>Provincia:</strong> <%= provincia %></p>
            <p><strong>Edad Calculada:</strong> <%= edad %> años</p>
            <p><strong>Sector:</strong> <%= sector %></p>
            <p><strong>Color de Perfil:</strong> 
                <span style="display: inline-block; width: 20px; height: 20px; background-color: <%= colorFavorito %>; border: 1px solid #000; vertical-align: middle;"></span>
            </p>

            <br>
            <div style="text-align: center;">
                <a href="index.jsp" style="color: #0044ff; text-decoration: none; font-weight: bold;">← Volver al Inicio</a>
            </div>
        </div>
    </main>

    <footer style="text-align: center; margin-top: 20px;">
        <p>&copy; 2026 Francisco Urgiles | Quito Entregas</p>
    </footer>
</body>
</html>