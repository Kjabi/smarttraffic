from flask import Flask
from routes.auth_routes import auth_bp
from routes.alert_routes import alert_bp
from routes.driver_routes import driver_bp
from utils.db import init_db

app = Flask(__name__)
app.config['SECRET_KEY'] = 'your_secret_key'

# Initialize database
init_db()

# Register Blueprints
app.register_blueprint(auth_bp, url_prefix='/auth')
app.register_blueprint(alert_bp, url_prefix='/alert')
app.register_blueprint(driver_bp, url_prefix='/driver')

if __name__ == '__main__':
    app.run(debug=True, host='0.0.0.0', port=5000)
