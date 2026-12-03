from flask import Blueprint, request, jsonify
from utils.db import db

driver_bp = Blueprint('driver', __name__)

@driver_bp.route('/history/<driver>', methods=['GET'])
def get_history(driver):
    cursor = db.cursor(dictionary=True)
    cursor.execute("SELECT * FROM alerts WHERE driver=%s ORDER BY timestamp DESC", (driver,))
    alerts = cursor.fetchall()
    cursor.close()
    return jsonify({"status": "success", "alerts": alerts})
