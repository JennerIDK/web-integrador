// publicidad.js — versión robusta
document.addEventListener('DOMContentLoaded', () => {
    // Datos iniciales
    let anuncios = [
        { id: 1, titulo: '¡Descuento del 50% en Laptops!', descripcion: 'Aprovecha nuestra oferta...', imagen: '/img/Laptop.avif' },
        { id: 2, titulo: 'Nuevo Stock: Periféricos Gaming', descripcion: 'Llegaron los últimos modelos...', imagen: '/img/Mouse.avif' },
        { id: 3, titulo: 'Artículos de Oficina', descripcion: 'Renueva tu espacio de trabajo...', imagen: '/img/Webcam.avif' },
    ];

    // Buscar contenedores (soporte para ad-grid o ads-container)
    const adGrid = document.getElementById('ads-container') || document.getElementById('ad-grid');
    const modal = document.getElementById('ad-modal');
    const form = document.getElementById('ad-form');
    const modalTitle = document.getElementById('modal-title');

    const openModalBtn = document.getElementById('openModalBtn');
    const closeModalBtn = document.getElementById('closeModalBtn');
    const cancelModalBtn = document.getElementById('cancelModalBtn');

    // Comprobación rápida de presencia de elementos para ayudar a depurar
    if (!adGrid) console.error('ERROR: contenedor de anuncios no encontrado (id="ads-container" o id="ad-grid").');
    if (!modal) console.error('ERROR: modal no encontrado (id="ad-modal").');
    if (!form) console.error('ERROR: formulario no encontrado (id="ad-form").');
    if (!openModalBtn) console.error('ERROR: botón abrir modal no encontrado (id="openModalBtn").');

    // Si faltan elementos críticos, evitar lanzar errores adicionales
    if (!adGrid || !modal || !form) return;

    // Renderizar
    function renderAds() {
        adGrid.innerHTML = '';
        anuncios.forEach((anuncio) => {
            const card = document.createElement('div');
            card.className = 'ad-card';
            card.setAttribute('data-id', anuncio.id);
            card.innerHTML = `
                <img src="${anuncio.imagen}" alt="${escapeHtml(anuncio.titulo)}" class="ad-image">
                <div class="ad-content">
                    <h3>${escapeHtml(anuncio.titulo)}</h3>
                    <p>${escapeHtml(anuncio.descripcion)}</p>
                </div>
                <div class="ad-actions">
                    <button class="ad-action-button edit-ad-btn" title="Modificar Anuncio">
                        <span class="material-icons">edit</span>
                    </button>
                    <button class="ad-action-button delete-ad-btn" title="Eliminar Anuncio">
                        <span class="material-icons">delete</span>
                    </button>
                </div>
            `;
            // Delegación mínima: seleccionar botones dentro de la tarjeta recién creada
            const editBtn = card.querySelector('.edit-ad-btn');
            const deleteBtn = card.querySelector('.delete-ad-btn');
            if (editBtn) editBtn.addEventListener('click', () => openModal(anuncio));
            if (deleteBtn) deleteBtn.addEventListener('click', () => {
                if (confirm(`¿Eliminar anuncio "${anuncio.titulo}"?`)) {
                    anuncios = anuncios.filter((a) => a.id !== anuncio.id);
                    guardarEnLocal();
                    renderAds();
                }
            });

            adGrid.appendChild(card);
        });
    }

    // Sanitizar texto básico para evitar problemas de HTML inyectado
    function escapeHtml(text) {
        if (!text && text !== 0) return '';
        return String(text)
            .replace(/&/g, "&amp;")
            .replace(/</g, "&lt;")
            .replace(/>/g, "&gt;")
            .replace(/"/g, "&quot;")
            .replace(/'/g, "&#039;");
    }

    // Modal
    function openModal(anuncio = null) {
        modal.classList.remove('hidden');
        if (anuncio) {
            modalTitle.textContent = 'Modificar Anuncio';
            document.getElementById('ad-id').value = anuncio.id;
            document.getElementById('ad-title').value = anuncio.titulo;
            document.getElementById('ad-description').value = anuncio.descripcion;
            document.getElementById('ad-image').value = anuncio.imagen;
        } else {
            modalTitle.textContent = 'Añadir Nuevo Anuncio';
            form.reset();
            document.getElementById('ad-id').value = '';
        }
    }

    function closeModal() {
        modal.classList.add('hidden');
    }

    // Guardar/editar
    form.addEventListener('submit', (e) => {
        e.preventDefault();
        const id = document.getElementById('ad-id').value;
        const titulo = document.getElementById('ad-title').value.trim();
        const descripcion = document.getElementById('ad-description').value.trim();
        const imagen = document.getElementById('ad-image').value.trim();

        if (!titulo || !descripcion || !imagen) {
            alert("Completa todos los campos antes de guardar.");
            return;
        }

        if (id) {
            const ad = anuncios.find((a) => a.id == id);
            if (ad) {
                ad.titulo = titulo;
                ad.descripcion = descripcion;
                ad.imagen = imagen;
            } else {
                console.warn('ID proporcionado no existe en anuncios:', id);
            }
        } else {
            const newAd = {
                id: anuncios.length ? anuncios[anuncios.length - 1].id + 1 : 1,
                titulo, descripcion, imagen
            };
            anuncios.push(newAd);
        }

        guardarEnLocal();
        closeModal();
        renderAds();
    });

    // Eventos botones (si existen)
    if (openModalBtn) openModalBtn.addEventListener('click', () => openModal());
    if (closeModalBtn) closeModalBtn.addEventListener('click', closeModal);
    if (cancelModalBtn) cancelModalBtn.addEventListener('click', closeModal);

    // Cerrar al hacer clic fuera del modal
    window.addEventListener('click', (e) => {
        if (e.target === modal) closeModal();
    });

    // Cerrar con Escape
    window.addEventListener('keydown', (e) => {
        if (e.key === 'Escape' && !modal.classList.contains('hidden')) closeModal();
    });

    // localStorage (opcional: persiste entre recargas)
    function guardarEnLocal() {
        try {
            localStorage.setItem('anuncios', JSON.stringify(anuncios));
        } catch (err) {
            console.warn('No se pudo guardar en localStorage:', err);
        }
    }
    function cargarDesdeLocal() {
        try {
            const data = localStorage.getItem('anuncios');
            if (data) anuncios = JSON.parse(data);
        } catch (err) {
            console.warn('No se pudo leer localStorage:', err);
        }
    }

    // Inicializar
    cargarDesdeLocal();
    renderAds();
}); // end DOMContentLoaded
