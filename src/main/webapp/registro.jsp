<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Registro de Usuario | Quito Entregas</title>
    <link rel="stylesheet" type="text/css" href="css/estilos.css?v1">
</head>
<body>
    <header>
        <a href="index.jsp" style="text-decoration: none;">
            <h1 style="color: blue" title="Volver al inicio">Quito<span style="color:red"> Entregas</span></h1>
        </a>
    </header>

    <nav>
        <a href="index.jsp">
            <img src="imagenes/logo_emblema.png" alt="Inicio" width="120" height="90" title="Volver al Inicio">
        </a>
        <a href="AGUA.jsp">
            <img src="imagenes/garrafon.png" alt="Acceso a Agua" width="80" height="80" title="Compra Agua">
        </a>
        <a href="GAS.jsp">
            <img src="imagenes/tanque_gas.png" alt="Acceso a Gas" width="80" height="80" title="Compra Gas">
        </a>
    </nav>

    <!-- Contenedor de Vipe Corregido -->
    <div class="mascot-container" style="position: fixed; bottom: 20px; right: 20px; z-index: 1000; width: 220px; display: flex; flex-direction: column; align-items: center;">
        
        <!-- Burbuja con clase correcta y margen ajustado -->
        <div class="speech-bubble" id="bot-message" style="margin-bottom: 15px; visibility: visible; opacity: 1;">
            ¡Hola! Soy Vipe. Te ayudaré con tu registro. ¡Empecemos!
        </div>

        <!-- Iframe con fondo blanco para evitar problemas de carga -->
        <iframe 
            id="bot-vipe"
            title="BOT VIPE ANIMATION by Oscar Creativo" 
            src="https://sketchfab.com/models/240c1f80db55416a99fa2ccd33da0efc/embed?autostart=1&ui_hint=0"
            frameborder="0" 
            allowfullscreen 
            allow="autoplay; fullscreen" 
            style="width: 220px; height: 220px; border-radius: 50%; border: 2px solid #1CAAD9; background-color: white; box-shadow: 0 4px 10px rgba(0,0,0,0.2);">
        </iframe>
    </div>

    <main>
        <form action="respuesta.jsp" method="post" id="registrationForm">
            <h2>Crear Cuenta</h2>

            <label for="cedula">Cédula (10 dígitos):</label>
            <input type="text" id="cedula" name="txtCedula" maxlength="10" required 
                   onfocus="updateBot('Necesito tu cédula para identificarte en el sistema.')">

            <label for="nombre">Nombre Completo:</label>
            <input type="text" id="nombre" name="txtNombre" required
                   onfocus="updateBot('¡Mucho gusto! ¿Cómo te llamas?')">

            <label for="fechaNac">Mes de Nacimiento:</label>
            <input type="month" id="fechaNac" name="txtMesNac" required
                   onfocus="updateBot('¿En qué mes celebras tu cumpleaños?')">

            <label for="estadoCivil">Estado Civil:</label>
            <select id="estadoCivil" name="selEstado" 
                    onfocus="updateBot('Selecciona tu estado civil actual.')">
                <option value="Soltero">Soltero/a</option>
                <option value="Casado">Casado/a</option>
                <option value="Divorciado">Divorciado/a</option>
                <option value="Union">Unión de Hecho</option>
            </select>

            <label>Lugar de Residencia:</label>
            <div style="margin-bottom: 15px;" onmouseover="updateBot('Dime en qué sector de Quito vives.')">
                <input type="radio" id="norte" name="radSector" value="Norte" checked> Norte
                <input type="radio" id="centro" name="radSector" value="Centro"> Centro 
                <input type="radio" id="sur" name="radSector" value="Sur"> Sur
            </div>

            <label for="color">Color Favorito:</label>
            <input type="color" id="color" name="txtColor" value="#0044ff"
                   onfocus="updateBot('¡Dale color a tu perfil! Elige tu favorito.')">

            <input type="submit" value="Registrarse" 
                   onmouseover="updateBot('¿Todo listo? ¡Presiona el botón para terminar!')">
        </form>
    </main>

    <footer>
        <ul>        
            <li><a href="https://www.linkedin.com/in/francisco-urgiles-775b25295/" target="_blank">Linkedin</a></li> 
            <li><a href="https://github.com/GUCZ15" target="_blank">GitHub</a></li>
            <li><a href="https://www.facebook.com/share/18ik5RaG62/" target="_blank">Facebook</a></li>
            <li><a href="https://www.instagram.com/francisco_urgiles?igsh=MWYyZ2Zzdjh6dDNxaQ==" target="_blank">Instagram</a></li>
            <li><a href="https://wa.me/593990452643" target="_blank">WhatsApp</a></li>
        </ul>
        <p>© 2026 Francisco Urgiles</p>
    </footer>

    <script>
        function updateBot(text) {
            const bubble = document.getElementById('bot-message');
            if (bubble) {
                bubble.innerText = text;
                // Reinicia la animación
                bubble.style.animation = 'none';
                bubble.offsetHeight; // trigger reflow
                bubble.style.animation = 'fadeIn 0.5s ease';
            }
        }
    </script>
</body>
</html>