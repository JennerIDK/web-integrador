document.addEventListener('DOMContentLoaded', () => {
    const salidaModal = document.getElementById('salida-modal');
    const salidaForm = document.getElementById('salida-form');
    const openSalidaModalBtn = document.getElementById('openSalidaModalBtn');
    const closeSalidaModalBtn = document.getElementById('closeSalidaModalBtn');
    const cancelSalidaModalBtn = document.getElementById('cancelSalidaModalBtn');
    const salidaTableBody = document.getElementById('salidasTableBody');
    const modalTitle = document.getElementById('salida-modal-title');

    let salidas = JSON.parse(localStorage.getItem('salidas')) || [];

    const saveSalidas = () => localStorage.setItem('salidas', JSON.stringify(salidas));

    const showModal = () => salidaModal.classList.remove('hidden');
    const hideModal = () => salidaModal.classList.add('hidden');

    function renderTable(data) {
        salidaTableBody.innerHTML = '';
        data.forEach(s => {
            const tr = document.createElement('tr');
            tr.innerHTML = `
                <td>${s.id}</td>
                <td>${s.producto}</td>
                <td>${s.cantidad}</td>
                <td>${s.destino}</td>
                <td>${s.fecha}</td>
                <td>${s.responsable}</td>
                <td class="actions-cell">
                    <button class="action-button edit-btn" data-id="${s.id}">
                        <span class="material-icons">edit</span>
                    </button>
                    <button class="action-button delete-btn" data-id="${s.id}">
                        <span class="material-icons">delete</span>
                    </button>
                </td>
            `;
            salidaTableBody.appendChild(tr);
        });
    }

    // Abrir modal
    openSalidaModalBtn.addEventListener('click', () => {
        salidaForm.reset();
        modalTitle.textContent = 'Registrar Salida';
        document.getElementById('salida-id').value = '';
        showModal();
    });

    // Cerrar modal
    closeSalidaModalBtn.addEventListener('click', hideModal);
    cancelSalidaModalBtn.addEventListener('click', hideModal);

    // Guardar salida
    salidaForm.addEventListener('submit', e => {
        e.preventDefault();
        const id = document.getElementById('salida-id').value;
        const producto = document.getElementById('salida-producto').value;
        const cantidad = document.getElementById('salida-cantidad').value;
        const destino = document.getElementById('salida-destino').value;
        const responsable = document.getElementById('salida-responsable').value;
        const fecha = document.getElementById('salida-fecha').value;

        if (!producto || !cantidad || !destino || !responsable || !fecha) {
            alert('Completa todos los campos');
            return;
        }

        if (id) {
            const idx = salidas.findIndex(s => s.id == id);
            salidas[idx] = { id: parseInt(id), producto, cantidad, destino, responsable, fecha };
        } else {
            const newId = salidas.length ? salidas[salidas.length - 1].id + 1 : 1;
            salidas.push({ id: newId, producto, cantidad, destino, responsable, fecha });
        }

        saveSalidas();
        renderTable(salidas);
        hideModal();
    });

    // Editar / eliminar
    salidaTableBody.addEventListener('click', e => {
        const editBtn = e.target.closest('.edit-btn');
        const deleteBtn = e.target.closest('.delete-btn');

        if (editBtn) {
            const id = editBtn.dataset.id;
            const s = salidas.find(sa => sa.id == id);
            document.getElementById('salida-id').value = s.id;
            document.getElementById('salida-producto').value = s.producto;
            document.getElementById('salida-cantidad').value = s.cantidad;
            document.getElementById('salida-destino').value = s.destino;
            document.getElementById('salida-responsable').value = s.responsable;
            document.getElementById('salida-fecha').value = s.fecha;
            modalTitle.textContent = 'Editar Salida';
            showModal();
        }

        if (deleteBtn) {
            const id = deleteBtn.dataset.id;
            const s = salidas.find(sa => sa.id == id);
            if (confirm(`¿Eliminar salida de ${s.producto}?`)) {
                salidas = salidas.filter(sa => sa.id != id);
                saveSalidas();
                renderTable(salidas);
            }
        }
    });

    // Buscar
    document.getElementById('searchSalidaButton').addEventListener('click', () => {
        const term = document.getElementById('searchSalidaInput').value.toLowerCase();
        const filtered = salidas.filter(s =>
            s.producto.toLowerCase().includes(term) ||
            s.responsable.toLowerCase().includes(term)
        );
        renderTable(filtered);
    });

    renderTable(salidas);
});
