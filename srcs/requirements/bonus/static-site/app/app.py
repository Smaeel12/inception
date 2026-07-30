from flask import Flask, render_template

app = Flask(__name__)

@app.route('/')
def home():
    infrastructure = [
        {"name": "NGINX", "port": "443", "status": "ONLINE", "desc": "TLS/SSL Reverse Proxy & Static Gateway", "color": "#38bdf8"},
        {"name": "WordPress", "port": "9000", "status": "ONLINE", "desc": "PHP-FPM FastCGI Core Application", "color": "#4ade80"},
        {"name": "MariaDB", "port": "3306", "status": "ONLINE", "desc": "Isolated Relational Database Engine", "color": "#facc15"},
        {"name": "VSFTPD", "port": "21 / 40000+", "status": "ONLINE", "desc": "Passive Mode File Transfer Protocol", "color": "#c084fc"},
        {"name": "Static Site", "port": "5000", "status": "ACTIVE", "desc": "Python Flask + Jinja2 Bonus Dashboard", "color": "#f472b6"}
    ]
    return render_template('index.html', services=infrastructure)
