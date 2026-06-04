<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quito Entregas | AGUA</title>
    <link rel="stylesheet" type="text/css" href="css/estilos.css">
</head>
<body>

    <header>
        <a href="index.jsp" style="text-decoration: none;">
            <h1 style="color: blue">Quito<span style="color:red"> Entregas</span></h1>
        </a>
    </header>

    <nav>
        <a href="index.jsp">
            <img src="imagenes/logo_emblema.png" alt="Inicio" width="120" height="90" title="Volver al Inicio">
        </a>
        <a href="GAS.jsp">
            <img src="imagenes/tanque_gas.png" alt="Acceso a Gas" width="90" height="90" title="Compra Gas">
        </a>
        <a href="Login.jsp">
            <img src="imagenes/login.png" alt="Login" width="90" height="90" title="Inicia sesión">
        </a>
    </nav>

    <div class="content">
        <main>
        	 <!--Modelo 3D-->
            <script type="module" src="https://ajax.googleapis.com/ajax/libs/model-viewer/4.0.0/model-viewer.min.js"></script>
			<h2 style=text-align:center ><span style="color:blue">Sección de<span style="color:red"> Agua</span></h2>
			<model-viewer 
    			src="imagenes/water_dispenser.glb" 
			    alt="Cilindro de Gas 3D" 
    			shadow-intensity="2" 
    			camera-controls 
    			style="width: 100%; height: 500px; background-color: #f0f0f0;">
			</model-viewer>
            <!-- Fin del Modelo 3D -->
            <article style="text-align: center;">
                
            <a href="aguaI.jsp">
            <h2 style="color: blue">Conoce Nuestras<span style="color:red"> instalaciones</span></h2>
            </a>
            </article>
        </main>

        <aside>
            <h3>Estado</h3>
            <p><strong>Ubicación:</strong> Quito, Ecuador</p>
            <hr style="margin: 10px 0;">
            <p>Servicio disponible próximamente para el sector Norte y Centro.</p>
        </aside>
    </div>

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

</body>
</html>