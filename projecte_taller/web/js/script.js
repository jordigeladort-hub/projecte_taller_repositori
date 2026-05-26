
// Adreca de la API (localhost perque el navegador accedeix directe)
const API = 'http://localhost:5000';

// quan la pagina carrega, mostrem cites i vehicles automaticament
window.onload = function() {
    carregarCites();
    carregarVehicles();
};

// enviament del formulari de nova cita
document.getElementById('citaForm').addEventListener('submit', async function(e) {
    e.preventDefault();

    const vehicle_id = parseInt(document.getElementById('vehicle_id').value);
    const data_cita = document.getElementById('data_cita').value;
    const servei_sollicitat = document.getElementById('servei_sollicitat').value;

    const response = await fetch(API + '/appointments', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ vehicle_id, data_cita, servei_sollicitat })
    });

    const result = await response.json();

    // mostrem el missatge si ok o error i recarguem la llista cites
    const missatge = document.getElementById('missatge');
    missatge.textContent = result.message;
    missatge.className = response.ok ? '' : 'error';

    if (response.ok) {
        this.reset();
        carregarCites(); // NOU: actualitzem la llista automaticament
    }
});

// funcio carregar i mostrar les cites a la taula
async function carregarCites() {
    const div = document.getElementById('llista-cites');
    const cites = await fetch(API + '/appointments').then(r => r.json());

    if (cites.length === 0) {
        div.innerHTML = '<p>No hi ha cites.</p>';
        return;
    }

    // taula de HTML amb les cites
    let html = '<table><tr><th>ID</th><th>Client</th><th>Vehicle</th><th>Matricula</th><th>Data</th><th>Servei</th></tr>';
    for (const c of cites) {
        html += `<tr>
            <td>${c.id}</td>
            <td>${c.client_nom}</td>
            <td>${c.model}</td>
            <td>${c.matricula}</td>
            <td>${c.data_cita}</td>
            <td>${c.servei_sollicitat}</td>
        </tr>`;
    }
    html += '</table>';
    div.innerHTML = html;
}

// funcio carregar i mostrar els vehicles a la taula
async function carregarVehicles() {
    const div = document.getElementById('llista-vehicles');
    const vehicles = await fetch(API + '/vehicles').then(r => r.json());

    if (vehicles.length === 0) {
        div.innerHTML = '<p>No hi ha vehicles.</p>';
        return;
    }

    let html = '<table><tr><th>ID</th><th>Matricula</th><th>Model</th><th>Any</th><th>Km</th></tr>';
    for (const v of vehicles) {
        html += `<tr>
            <td>${v.id}</td>
            <td>${v.matricula}</td>
            <td>${v.model}</td>
            <td>${v.any_fabricacio}</td>
            <td>${v.quilometres}</td>
        </tr>`;
    }
    html += '</table>';
    div.innerHTML = html;
}
