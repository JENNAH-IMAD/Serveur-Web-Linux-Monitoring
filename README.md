# 🌐 Mini-Projet : Serveur Web Linux + Monitoring

![Linux](https://img.shields.io/badge/OS-Linux-blue?logo=linux)
![Nginx](https://img.shields.io/badge/Server-Nginx-green?logo=nginx)
![Bash](https://img.shields.io/badge/Script-Bash-lightgrey?logo=gnu-bash)
![UFW](https://img.shields.io/badge/Security-UFW-orange)
![Monitoring](https://img.shields.io/badge/Monitoring-htop-success)
![Status](https://img.shields.io/badge/Project-Completed-brightgreen)

**Auteur : Imad**

Mini-projet d’administration système sous Ubuntu : installation d’un serveur web (Nginx), sécurisation via UFW, ajout d’outils de monitoring (htop) et script de sauvegarde automatique.

---

## 🎯 Objectif

Déployer un serveur web Linux complet avec :

- Installation et vérification de Nginx.
- Création d’une page HTML personnalisée.
- Lecture proactive des journaux système et applicatifs.
- Installation d’outils de monitoring.
- Mise en place d’un firewall UFW limité au strict nécessaire.
- Script de sauvegarde automatique en Bash.
- Tests finaux accompagnés de captures d’écran.

Ce projet consolide les bases d’administration système Linux.

---

## 🧰 Technologies utilisées

- Ubuntu Server (22.04 LTS recommandé)
- Nginx
- UFW
- htop
- Bash scripting
- tar / gzip

---

## 📌 Étapes du projet

### 1️⃣ Installation de Nginx

```bash
sudo apt update
sudo apt install nginx -y
systemctl status nginx
```

### 2️⃣ Déploiement de la page HTML

- Chemin par défaut : `/var/www/html/`
- Création du fichier :

```bash
sudo tee /var/www/html/index.html < html/index.html
```

- Test dans le navigateur : `http://127.0.0.1`

📸 Capture : affichage dans le navigateur  
![Page Web](screenshots/webpage.png)

### 3️⃣ Vérification des logs

```bash
sudo tail -f /var/log/nginx/access.log
sudo tail -f /var/log/nginx/error.log
sudo journalctl -xe
```

### 4️⃣ Installation du monitoring (htop)

```bash
sudo apt install htop -y
htop
```

### 5️⃣ Configuration du firewall UFW

```bash
sudo ufw enable
sudo ufw allow 'Nginx HTTP'
sudo ufw allow OpenSSH
sudo ufw status
```

### 6️⃣ Script de sauvegarde automatique

```bash
chmod +x backup.sh
./backup.sh
```

📸 Résultat du backup  
![Backup Result](screenshots/backup.png)

### 7️⃣ Terminal & supervision

- `htop` pour visualiser les ressources.
- `ufw status` pour valider la sécurité.

📸 Exemple de terminal  
![Terminal Setup](screenshots/terminal.png)

---

## 📁 Structure recommandée

```
.
├── README.md
├── backup.sh
├── html/
│   └── index.html
└── screenshots/
    ├── webpage.png
    ├── terminal.png
    └── backup.png
```

---

## ✅ Résultat final

- Serveur Nginx opérationnel.
- Page HTML fonctionnelle.
- Monitoring en place avec htop.
- Firewall UFW verrouillé.
- Script de backup automatisé.
- Documentation professionnelle avec captures d’écran.
- Projet prêt pour GitHub 🚀

---

## 🔎 Tests rapides

1. `curl http://127.0.0.1` doit afficher “Backup Test - Imad”.
2. `sudo ufw status` doit inclure `OpenSSH` et `Nginx HTTP`.
3. `./backup.sh` doit générer `~/backups/backup-YYYY-MM-DD-HH-MM-SS.tar.gz`.

---

Mini-projet documenté par Imad – prêt à être cloné et déployé.

