

from flask import Flask, request, jsonify
import mysql.connector
import time

## importem CORS per solucionar problema del navegador no carrega be (bloqueja)
from flask_cors import CORS

app = Flask(__name__)

## activem CORS perque el navegador permeti les peticions d localhost:8080 a localhost:5000
CORS(app)

def connect_db():
    # NOU: reintenta la connexio fins que la base de dades estigui llesta
    # (MariaDB tarda uns segons a arrencar dins Docker)
    for _ in range(10):
        try:
            return mysql.connector.connect(
                host="db",
                user="root",
                password="example",
                database="taller"
            )
        except mysql.connector.Error:
            time.sleep(3)
    raise Exception("No s'ha pogut connectar a la base de dades")

# ruta per llistar vehicles 
@app.route('/vehicles', methods=['GET'])
def get_vehicles():
    db = connect_db()
    cursor = db.cursor(dictionary=True)
    cursor.execute("SELECT * FROM vehicles")
    vehicles = cursor.fetchall()
    db.close()
    return jsonify(vehicles)

## ruta per llistar cites
# Fa un JOIN per mostrar el nom del client i la matricula del vehicle
@app.route('/appointments', methods=['GET'])
def get_appointments():
    db = connect_db()
    cursor = db.cursor(dictionary=True)
    cursor.execute("""
        SELECT c.id, c.data_cita, c.servei_sollicitat,
               v.matricula, v.model,
               cl.nom AS client_nom
        FROM cites c
        JOIN vehicles v ON c.vehicle_id = v.id
        JOIN clients cl ON v.client_id = cl.id
        ORDER BY c.data_cita DESC
    """)
    appointments = cursor.fetchall()
    db.close()
    # convertim les dates a text per poder enviar-les en JSON
    for a in appointments:
        if a['data_cita']:
            a['data_cita'] = str(a['data_cita'])
    return jsonify(appointments)

## ruta per crear una cita 
@app.route('/appointments', methods=['POST'])
def create_appointment():
    data = request.get_json()
    db = connect_db()
    cursor = db.cursor()
    cursor.execute(
        "INSERT INTO cites (vehicle_id, data_cita, servei_sollicitat) VALUES (%s, %s, %s)",
        (data['vehicle_id'], data['data_cita'], data['servei_sollicitat'])
    )
    db.commit()
    db.close()
    return jsonify({'message': 'Cita creada'}), 201

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)
