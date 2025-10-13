<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestión de Usuarios</title>

    <!-- Estilos -->
    <link rel="stylesheet" href="<c:url value='/css/dashboard.css'/>">
    <link rel="stylesheet" href="<c:url value='/css/gestion-usuarios.css'/>">
    <link rel="stylesheet" href="<c:url value='/css/lista-productos.css'/>">
    <link rel="stylesheet" href="<c:url value='/css/modal.css'/>">
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
</head>
<body>

<div class="container">
    <!-- Sidebar -->
    <jsp:include page="/WEB-INF/views/sidebar.jsp" />

    <!-- Contenido principal -->
    <main class="main-content">
        <header class="main-header">
            <h1>Gestión de Usuarios</h1>
            <div class="header-actions">
                <button class="add-button" id="openUserModalBtn">
                    <span class="material-icons">person_add</span>Agregar Usuario
                </button>
                <div class="user-info">
                    <span>Hola, Usuario</span>
                    <span class="material-icons">account_circle</span>
                </div>
            </div>
        </header>

        <section class="user-management-section">
            <div class="list-actions">
                <div class="search-box">
                    <input type="text" id="searchInput" placeholder="Buscar por nombre o email...">
                    <button id="searchButton"><span class="material-icons">search</span></button>
                </div>
            </div>

            <!-- Tabla de usuarios -->
            <table class="user-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Nombre</th>
                        <th>Email</th>
                        <th>Rol</th>
                        <th>Estado</th>
                        <th>Acciones</th>
                    </tr>
                </thead>
                <tbody id="userTableBody">
                    <!-- Se llena dinámicamente -->
                </tbody>
            </table>
        </section>
    </main>

    <!-- Footer -->
    <jsp:include page="/WEB-INF/views/footer.jsp" />
</div>

<!-- Modal para crear o editar usuario -->
<div id="user-modal" class="modal-backdrop hidden">
    <div class="modal-content">
        <h2 id="modal-title">Agregar Usuario</h2>
        <form id="user-form">
            <input type="hidden" id="user-id">

            <div class="form-group">
                <label for="user-name">Nombre</label>
                <input type="text" id="user-name" placeholder="Nombre completo" required>
            </div>

            <div class="form-group">
                <label for="user-email">Correo electrónico</label>
                <input type="email" id="user-email" placeholder="correo@ejemplo.com" required>
            </div>

            <div class="form-group">
                <label for="user-role">Rol</label>
                <select id="user-role">
                    <option value="Empleado">Empleado</option>
                    <option value="Administrador">Administrador</option>
                </select>
            </div>

            <div class="form-group">
                <label for="user-status">Estado</label>
                <select id="user-status">
                    <option value="Activo">Activo</option>
                    <option value="Inactivo">Inactivo</option>
                </select>
            </div>

            <div class="modal-actions">
                <button type="submit" id="saveUserBtn">Guardar</button>
                <button type="button" id="cancelUserModalBtn" class="cancel">Cancelar</button>
            </div>
        </form>

        <button class="modal-close" id="closeUserModalBtn">
            <span class="material-icons">close</span>
        </button>
    </div>
</div>

<!-- Script -->
<script src="<c:url value='/js/gestion-usuarios.js'/>"></script>
</body>
</html>
