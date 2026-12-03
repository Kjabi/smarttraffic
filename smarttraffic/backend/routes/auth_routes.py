from flask import Blueprint, request, jsonify

auth_bp = Blueprint('auth', __name__)

DRIVERS = {
    "driver1": "12345",
    "driver2": "54321"
}

@auth_bp.route('/login', methods=['POST'])
def login():
    data = request.json
    username = data.get('username')
    password = data.get('password')

    if username in DRIVERS and DRIVERS[username] == password:
        return jsonify({"status": "success", "message": "Login successful"})
    else:
        return jsonify({"status": "error", "message": "Invalid credentials"}), 401
