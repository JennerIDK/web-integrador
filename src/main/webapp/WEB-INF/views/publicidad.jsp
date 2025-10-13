<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestión de Publicidad</title>

    <link rel="stylesheet" href="<c:url value='/css/dashboard.css'/>">
    <link rel="stylesheet" href="<c:url value='/css/publicidad.css'/>">
    <link rel="stylesheet" href="<c:url value='/css/modal-publicidad.css'/>">
    <link rel="stylesheet" href="<c:url value='/css/lista-productos.css'/>">
    <link rel="stylesheet" href="<c:url value='/css/creacion-producto.css'/>">

    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
</head>
<body>

<div class="container">
    
    <!-- Sidebar -->
    <jsp:include page="/WEB-INF/views/sidebar.jsp" />

    <main class="main-content">
                    <header class="main-header">
                <h1>Gestión de Publicidad</h1>
                <div class="header-actions">
                    <button class="add-button" id="openModalBtn">
                        <span class="material-icons">add_circle_outline</span>Agregar Publicidad
                    </button>
                    <div class="user-info">
                        <span>Hola, Usuario</span>
                        <span class="material-icons">account_circle</span>
                    </div>
                </div>
            </header>
            <section class="ad-grid" id="ad-grid">
        <!-- Modal para crear o editar publicidad -->
<div id="ad-modal" class="modal-backdrop hidden">
    <div class="modal-content">
        <h2 id="modal-title">Añadir Nuevo Anuncio</h2>
        <form id="ad-form">
            <input type="hidden" id="ad-id">
            <div class="form-group">
                <label for="ad-title">Título</label>
                <input type="text" id="ad-title" placeholder="Título del anuncio">
            </div>
            <div class="form-group">
                <label for="ad-description">Descripción</label>
                <textarea id="ad-description" placeholder="Descripción del anuncio"></textarea>
            </div>
            <div class="form-group">
                <label for="ad-image">URL de la Imagen</label>
                <input type="text" id="ad-image" placeholder="/img/ejemplo.jpg">
            </div>
            <div class="modal-actions">
                <button type="submit" id="addAdButton">Guardar</button>
                <button type="button" id="cancelModalBtn" class="cancel">Cancelar</button>
            </div>
        </form>
        <button class="modal-close" id="closeModalBtn">
            <span class="material-icons">close</span>
        </button>
    </div>
</div>
        <!-- Contenedor de anuncios -->
        <div id="ads-container" class="ads-container">
            <!-- Los anuncios se cargarán aquí dinámicamente -->
        </div>

    </section>
    </main>
    

    <!-- Footer -->
    <jsp:include page="/WEB-INF/views/footer.jsp" />
</div>
<script src="<c:url value='/js/publicidad.js'/>"></script>
</body>
</html>
