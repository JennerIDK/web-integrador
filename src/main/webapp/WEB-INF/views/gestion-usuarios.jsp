<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestión de Usuarios</title>
    <link rel="stylesheet" href="<c:url value='/css/dashboard.css'/>">
    <link rel="stylesheet" href="<c:url value='/css/gestion-usuarios.css'/>">
    <link rel="stylesheet" href="<c:url value='/css/catalogo.css'/>">
    <link rel="stylesheet" href="<c:url value='/css/lista-productos.css'/>">
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
</head>
<body>

    <div class="container">
        
        <!-- Sidebar -->
            <jsp:include page="/WEB-INF/views/sidebar.jsp" />

        <main class="main-content">
            <header class="main-header">
                <h1>Gestión de Usuarios</h1>
                <div class="header-actions">
                    <button class="add-button" id="addUserButton"><span class="material-icons">person_add</span>Agregar Usuario</button>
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
                        </tbody>
                </table>
            </section>
        </main>
        <!-- Footer -->
        <jsp:include page="/WEB-INF/views/footer.jsp" />
    </div>
    
    <script src="<c:url value='/js/gestion-usuarios.js'/>"></script>
</body>
</html>