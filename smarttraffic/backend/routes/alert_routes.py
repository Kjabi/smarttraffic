from flask import Blueprint, request, jsonify
from utils.db import db
from datetime import datetime

alert_bp = Blueprint('alert', __name__)

@alert_bp.route('/send', methods=['POST'])
def send_alert():
    data = request.json
    driver = data.get('driver')
    lat = data.get('lat')
    lon = data.get('lon')

    cursor = db.cursor()
    query = "INSERT INTO alerts (driver, lat, lon, timestamp, status) VALUES (%s, %s, %s, %s, %s)"
    cursor.execute(query, (driver, lat, lon, datetime.now(), 'Sent'))
    db.commit()
    cursor.close()

    # Future: Notify police dashboard / IoT signals here

    return jsonify({"status": "success", "message": "Alert sent successfully"})
