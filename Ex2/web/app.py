from flask import Flask, request, render_template, redirect, url_for
import random

app = Flask(__name__)

def generer_ip():
    return f"{random.randint(1, 223)}.{random.randint(0, 255)}.{random.randint(0, 255)}.{random.randint(1, 254)}"

def get_class(ip):
    first = int(ip.split('.')[0])
    if 1 <= first <= 126:
        return "A"
    elif 128 <= first <= 191:
        return "B"
    elif 192 <= first <= 223:
        return "C"
    elif 224 <= first <= 239:
        return "D"
    else:
        return "Autre"

@app.route('/', methods=['GET', 'POST'])
def index():
    message = request.args.get('message', '')
    ip = request.args.get('ip') or request.form.get('ip') or generer_ip()

    if request.method == 'POST':
        if request.form.get('action') == 'new':
            return redirect(url_for('index'))

        reponse = request.form.get('answer', '').strip().upper()
        if reponse not in {"A", "B", "C", "D"}:
            message = "Merci d'entrer uniquement A, B, C ou D."
            return redirect(url_for('index', message=message, ip=ip))

        real_class = get_class(ip)
        if reponse == real_class:
            message = f"Bonne réponse Mr Butelle serait fier de toi ! {ip} est bien une adresse de classe {real_class}."
        else:
            message = f"Mauvaise réponse... {ip} appartient à la classe {real_class}."
        return redirect(url_for('index', message=message))

    return render_template("index.html", ip=ip, message=message)

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=80)
