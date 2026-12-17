<div align="center">

# Serveur Web Linux et Monitoring

**Mini-projet d’administration système sous Ubuntu : serveur Nginx, pare-feu UFW, supervision avec htop et sauvegarde automatique en Bash**

![Ubuntu](https://img.shields.io/badge/Ubuntu-22.04_LTS-E95420?logo=ubuntu&logoColor=white)
![Nginx](https://img.shields.io/badge/Nginx-serveur_web-009639?logo=nginx&logoColor=white)
![UFW](https://img.shields.io/badge/UFW-pare--feu-orange)
![htop](https://img.shields.io/badge/htop-monitoring-success)
![Bash](https://img.shields.io/badge/Bash-script-4EAA25?logo=gnubash&logoColor=white)

<br>

<img src="screenshots/page-nginx.jpg" alt="Page HTML servie par Nginx" width="80%">

</div>

---

## Sommaire

- [Objectif](#objectif)
- [Technologies](#technologies)
- [Mise en place pas à pas](#mise-en-place-pas-à-pas)
- [Captures](#captures)
- [Vérifications](#vérifications)
- [Structure du dépôt](#structure-du-dépôt)
- [Auteur](#auteur)

---

## Objectif

Déployer et sécuriser un serveur web Linux complet :

- installer et vérifier **Nginx** ;
- publier une page HTML personnalisée ;
- lire les journaux système et applicatifs ;
- superviser les ressources avec **htop** ;
- limiter les accès réseau avec **UFW** ;
- sauvegarder le site avec un **script Bash** horodaté.

---

## Technologies

| Domaine | Outils |
| --- | --- |
| Système | Ubuntu Server 22.04 LTS (ou plus récent) |
| Serveur web | Nginx |
| Sécurité | UFW |
| Supervision | htop, `journalctl`, journaux Nginx |
| Sauvegarde | Bash, `tar`, `gzip` |

---

## Mise en place pas à pas

### 1. Installer Nginx

```bash
sudo apt update
sudo apt install nginx -y
systemctl status nginx
```

### 2. Publier la page HTML

```bash
git clone https://github.com/JENNAH-IMAD/Serveur-Web-Linux-Monitoring.git
cd Serveur-Web-Linux-Monitoring
sudo cp html/index.html /var/www/html/index.html
```

Ouvrez ensuite **http://127.0.0.1** dans le navigateur.

### 3. Consulter les journaux

```bash
sudo tail -f /var/log/nginx/access.log
sudo tail -f /var/log/nginx/error.log
sudo journalctl -xe
```

### 4. Superviser les ressources

```bash
sudo apt install htop -y
htop
```

### 5. Configurer le pare-feu

Autorisez SSH avant d’activer UFW pour ne pas couper une session à distance.

```bash
sudo ufw allow OpenSSH
sudo ufw allow 'Nginx HTTP'
sudo ufw enable
sudo ufw status
```

### 6. Sauvegarder le site

Le script `backup.sh` archive `/var/www/html` dans `~/backups/backup-AAAA-MM-JJ-HH-MM-SS.tar.gz`.

```bash
chmod +x backup.sh
./backup.sh
```

Pour une sauvegarde quotidienne à 2 h, ajoutez une tâche cron avec `crontab -e` :

```cron
0 2 * * * /chemin/vers/backup.sh
```

---

## Captures

| Script de sauvegarde | Exécution de la sauvegarde |
| :---: | :---: |
| <img src="screenshots/backup.png" alt="Script backup.sh dans nano" width="100%"> | <img src="screenshots/terminal.png" alt="Résultat de la sauvegarde dans le terminal" width="100%"> |

| Page servie sur la machine virtuelle |
| :---: |
| <img src="screenshots/webpage.png" alt="Page affichée dans Firefox sur la VM Ubuntu" width="80%"> |

---

## Vérifications

| Test | Résultat attendu |
| --- | --- |
| `curl http://127.0.0.1` | La page contient « Backup Test - Imad » |
| `sudo ufw status` | Les règles `OpenSSH` et `Nginx HTTP` sont actives |
| `./backup.sh` | Une archive `backup-<date>.tar.gz` apparaît dans `~/backups` |
| `systemctl status nginx` | Le service est `active (running)` |

---

## Structure du dépôt

```text
.
├── README.md
├── backup.sh          # Sauvegarde horodatée de /var/www/html
├── html/
│   └── index.html     # Page publiée par Nginx
└── screenshots/       # Captures du projet
```

---

## Auteur

**Imad Jennah** · [GitHub](https://github.com/JENNAH-IMAD) · [LinkedIn](https://www.linkedin.com/in/imad-jennah/)
