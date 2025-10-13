<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Lista de Productos</title>

    <!-- Estilos -->
    <link rel="stylesheet" href="<c:url value='/css/dashboard.css'/>">
    <link rel="stylesheet" href="<c:url value='/css/lista-productos.css'/>">
    <link rel="stylesheet" href="<c:url value='/css/creacion-producto.css'/>">
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
</head>

<body>

    <div class="container">
        
        <!-- Sidebar -->
        <jsp:include page="/WEB-INF/views/sidebar.jsp" />

        <!-- Contenido principal -->
        <main class="main-content">
            <header class="main-header">
                <h1>Lista de Productos</h1>
                <div class="header-actions">
                    <button class="add-button" id="openModalBtn">
                        <span class="material-icons">add_circle_outline</span>Agregar Producto
                    </button>
                    <div class="user-info">
                        <span>Hola, Usuario</span>
                        <span class="material-icons">account_circle</span>
                    </div>
                </div>
            </header>
            
            <section class="list-section">
                <div class="list-actions">
                    <div class="search-box">
                        <form action="#" method="get" onsubmit="return false;">
                            <input type="text" name="query" id="searchInput" placeholder="Buscar por nombre o código...">
                            <button id="searchButton" type="submit">
                                <span class="material-icons">search</span>
                            </button>
                        </form>
                    </div>
                </div>

                <table class="product-table">
                    <thead>
                        <tr>
                            <th>Código</th>
                            <th>Nombre</th>
                            <th>Precio</th>
                            <th>Cantidad</th>
                            <th>Stock</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>
                    <tbody id="productTableBody">
                        <c:forEach var="p" items="${miListaProducto}">
                            <tr>
                                <td>${p.idProducto}</td>
                                <td>${p.nombre}</td>
                                <td>${p.precio}</td>
                                <td>${p.stock}</td>
                                <td>${p.estado}</td>
                                <td class="actions-cell">
                                    <button class="action-button edit-btn" data-codigo="${p.idProducto}" title="Editar">
                                        <span class="material-icons">edit</span>
                                    </button>
                                    <button class="action-button delete-btn" data-codigo="${p.idProducto}" title="Eliminar">
                                        <span class="material-icons">delete</span>
                                    </button>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </section>
        </main>

        <!-- Footer -->
        <jsp:include page="/WEB-INF/views/footer.jsp" />

    </div>

    <!-- 🔹 Modal para agregar o editar producto -->
    <div id="product-modal" class="modal-backdrop hidden">
        <div class="modal-content">
            <div class="modal-header">
                <h2 id="modal-title">Añadir Nuevo Producto</h2>
                <button class="close-btn">&times;</button>
            </div>
            <div class="modal-body">
                <form id="product-form">
                    <input type="hidden" id="product-code">
                    <div class="form-group">
                        <label for="product-name">Nombre del Producto</label>
                        <input type="text" id="product-name" required>
                    </div>
                    <div class="form-group">
                        <label for="product-price">Precio</label>
                        <input type="number" id="product-price" step="0.01" required>
                    </div>
                    <div class="form-group">
                        <label for="product-quantity">Cantidad</label>
                        <input type="number" id="product-quantity" required>
                    </div>
                    <div class="form-group">
                        <label for="product-stock">Estado del Stock</label>
                        <select id="product-stock">
                            <option value="Disponible">Disponible</option>
                            <option value="Bajo">Bajo</option>
                            <option value="Agotado">Agotado</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label for="product-description">Descripción</label>
                        <textarea id="product-description" rows="3"></textarea>
                    </div>
                    <div class="form-actions">
                        <button type="submit" class="save-btn">Guardar</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- 🔹 Scripts -->
    <script src="<c:url value='/js/lista-productos.js'/>"></script>

</body>
</html>
