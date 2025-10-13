<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestión de Salidas</title>

    <link rel="stylesheet" href="<c:url value='/css/dashboard.css'/>">
    <link rel="stylesheet" href="<c:url value='/css/modal.css'/>">
    <link rel="stylesheet" href="<c:url value='/css/gestion-salidas.css'/>">
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
</head>
<body>
<div class="container">
    <jsp:include page="/WEB-INF/views/sidebar.jsp" />

    <main class="main-content">
<header class="main-header">
    <h1>Gestión de Salidas</h1>
    <div class="header-actions">
        <button class="add-button" id="openSalidaModalBtn">
            <span class="material-icons">exit_to_app</span>Registrar Salida
        </button>
        <div class="user-info">
            <span>Hola, Usuario</span>
            <span class="material-icons">account_circle</span>
        </div>
    </div>
</header>


        <section class="salidas-section">
            <div class="list-actions">
                <div class="search-box">
                    <input type="text" id="searchSalidaInput" placeholder="Buscar por producto o responsable...">
                    <button id="searchSalidaButton"><span class="material-icons">search</span></button>
                </div>
            </div>

            <table class="salidas-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Producto</th>
                        <th>Cantidad</th>
                        <th>Destino</th>
                        <th>Fecha</th>
                        <th>Responsable</th>
                        <th>Acciones</th>
                    </tr>
                </thead>
                <tbody id="salidasTableBody">
                    <!-- Se llena con JS -->
                </tbody>
            </table>
        </section>
    </main>

    <jsp:include page="/WEB-INF/views/footer.jsp" />
</div>

<!-- Modal para registrar salida -->
<div id="salida-modal" class="modal-backdrop hidden">
    <div class="modal-content">
        <h2 id="salida-modal-title">Registrar Salida</h2>
        <form id="salida-form">
            <input type="hidden" id="salida-id">

            <div class="form-group">
                <label for="salida-producto">Producto</label>
                <input type="text" id="salida-producto" placeholder="Nombre del producto" required>
            </div>

            <div class="form-group">
                <label for="salida-cantidad">Cantidad</label>
                <input type="number" id="salida-cantidad" placeholder="Ej: 10" required min="1">
            </div>

            <div class="form-group">
                <label for="salida-destino">Destino</label>
                <input type="text" id="salida-destino" placeholder="Ej: Tienda Central" required>
            </div>

            <div class="form-group">
                <label for="salida-responsable">Responsable</label>
                <input type="text" id="salida-responsable" placeholder="Nombre del encargado" required>
            </div>

            <div class="form-group">
                <label for="salida-fecha">Fecha</label>
                <input type="date" id="salida-fecha" required>
            </div>

            <div class="modal-actions">
                <button type="submit" id="saveSalidaBtn">Guardar</button>
                <button type="button" id="cancelSalidaModalBtn" class="cancel">Cancelar</button>
            </div>
        </form>

        <button class="modal-close" id="closeSalidaModalBtn">
            <span class="material-icons">close</span>
        </button>
    </div>
</div>

<script src="<c:url value='/js/gestion-salidas.js'/>"></script>
</body>
</html>
