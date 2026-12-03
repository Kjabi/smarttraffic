class Alert:
    def __init__(self, alert_id, driver, lat, lon, timestamp, status):
        self.alert_id = alert_id
        self.driver = driver
        self.lat = lat
        self.lon = lon
        self.timestamp = timestamp
        self.status = status
