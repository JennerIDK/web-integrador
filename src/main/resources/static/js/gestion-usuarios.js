document.addEventListener('DOMContentLoaded', () => {
    const userTableBody = document.getElementById('userTableBody');
    const openModalBtn = document.getElementById('openUserModalBtn');
    const closeModalBtn = document.getElementById('closeUserModalBtn');
    const cancelModalBtn = document.getElementById('cancelUserModalBtn');
    const modal = document.getElementById('user-modal');
    const modalTitle = document.getElementById('modal-title');
    const userForm = document.getElementById('user-form');

    const userIdInput = document.getElementById('user-id');
    const userNameInput = document.getElementById('user-name');
    const userEmailInput = document.getElementById('user-email');
    const userRoleInput = document.getElementById('user-role');
    const userStatusInput = document.getElementById('user-status');

    // Datos en localStorage o ejemplo
    let usuarios = JSON.parse(localStorage.getItem('usuarios')) || [
        { id: 1, nombre: 'Juan Pérez', email: 'juan.perez@almacen.com', rol: 'Administrador', estado: 'Activo' },
        { id: 2, nombre: 'María López', email: 'maria.lopez@almacen.com', rol: 'Empleado', estado: 'Activo' },
    ];

    const saveUsers = () => localStorage.setItem('usuarios', JSON.stringify(usuarios));

    // Renderizar tabla
    function renderTable(data) {
        userTableBody.innerHTML = '';
        data.forEach(user => {
            const tr = document.createElement('tr');
            tr.innerHTML = `
                <td>${user.id}</td>
                <td>${user.nombre}</td>
                <td>${user.email}</td>
                <td>${user.rol}</td>
                <td><span class="status ${user.estado.toLowerCase()}">${user.estado}</span></td>
                <td class="actions-cell">
                    <button class="action-button edit-btn" data-id="${user.id}"><span class="material-icons">edit</span></button>
                    <button class="action-button delete-btn" data-id="${user.id}"><span class="material-icons">delete</span></button>
                </td>
            `;
            userTableBody.appendChild(tr);
        });
    }

    // Mostrar / ocultar modal
    const showModal = () => modal.classList.remove('hidden');
    const hideModal = () => modal.classList.add('hidden');

    // --- Abrir modal ---
    openModalBtn.addEventListener('click', () => {
        modalTitle.textContent = 'Agregar Usuario';
        userForm.reset();
        userIdInput.value = '';
        showModal();
    });

    // --- Cerrar modal ---
    closeModalBtn.addEventListener('click', hideModal);
    cancelModalBtn.addEventListener('click', hideModal);
    modal.addEventListener('click', e => {
        if (e.target === modal) hideModal();
    });

    // --- Guardar usuario ---
    userForm.addEventListener('submit', e => {
        e.preventDefault();
        const id = userIdInput.value;
        const nombre = userNameInput.value.trim();
        const email = userEmailInput.value.trim();
        const rol = userRoleInput.value;
        const estado = userStatusInput.value;

        if (!nombre || !email) return alert('Completa todos los campos');

        if (id) {
            const idx = usuarios.findIndex(u => u.id == id);
            usuarios[idx] = { id: parseInt(id), nombre, email, rol, estado };
        } else {
            const newId = usuarios.length ? usuarios[usuarios.length - 1].id + 1 : 1;
            usuarios.push({ id: newId, nombre, email, rol, estado });
        }

        saveUsers();
        renderTable(usuarios);
        hideModal();
    });

    // --- Editar / Eliminar ---
    userTableBody.addEventListener('click', e => {
        const editBtn = e.target.closest('.edit-btn');
        const deleteBtn = e.target.closest('.delete-btn');

        if (editBtn) {
            const id = editBtn.dataset.id;
            const user = usuarios.find(u => u.id == id);
            modalTitle.textContent = 'Editar Usuario';
            userIdInput.value = user.id;
            userNameInput.value = user.nombre;
            userEmailInput.value = user.email;
            userRoleInput.value = user.rol;
            userStatusInput.value = user.estado;
            showModal();
        }

        if (deleteBtn) {
            const id = deleteBtn.dataset.id;
            const user = usuarios.find(u => u.id == id);
            if (confirm(`¿Eliminar a ${user.nombre}?`)) {
                usuarios = usuarios.filter(u => u.id != id);
                saveUsers();
                renderTable(usuarios);
            }
        }
    });

    // --- Buscar ---
    document.getElementById('searchButton').addEventListener('click', () => {
        const term = document.getElementById('searchInput').value.toLowerCase();
        const filtered = usuarios.filter(u =>
            u.nombre.toLowerCase().includes(term) || u.email.toLowerCase().includes(term)
        );
        renderTable(filtered);
    });

    // Inicial
    renderTable(usuarios);
});
