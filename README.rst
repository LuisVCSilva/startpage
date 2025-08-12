Startpage for Firefox
=====================

A minimal, functional, and visually appealing **custom startpage** for Firefox (or any browser).  
Includes quick-access links, categorized sections, live weather, and an RSS news feed — all running locally on your machine.

Features
--------

- 📌 **Quick Links** grouped by category (General, Social, Dev, Streaming, Productivity, Education, Banking)
- 📰 **RSS News Feed** (BBC Portuguese, random article refresh every few seconds)
- 🌤 **Weather Widget** (Open-Meteo API)
- ⏰ **Clock & Date**
- 🔍 **Search bar** with shortcut hints (YouTube, Reddit, GitHub)
- 🎨 **Dark transparent UI** with hover animations

Project Structure
-----------------

::

  startpage/
  - index.html    # Main page
  - style.css     # Custom styles
  - script.js     # JavaScript functionality
  - fundo_1.gif   # Background image
  - deploy.sh     # Deployment script to /var/www/startpage/

Deployment
----------

1. Clone the repository:

::

  git clone https://github.com/YOUR_USERNAME/startpage.git
  cd startpage

2. Deploy to `/var/www/startpage/` (local web server directory):

Make the deploy script executable and run it:

::

  chmod +x deploy.sh
  ./deploy.sh

This will:

- Sync your local startpage files to `/var/www/startpage/`
- Set correct ownership for Nginx (`www-data`)

Setting up Nginx Locally
------------------------

1. Install Nginx:

::

  sudo apt update
  sudo apt install nginx -y

2. Create an Nginx config for the startpage:

::

  sudo nano /etc/nginx/sites-available/startpage

Paste the following into the file:

::

  server {
      listen 80;
      server_name localhost;

      root /var/www/startpage;
      index index.html;

      location / {
          try_files $uri $uri/ =404;
      }
  }

3. Enable the site and disable the default:

::

  sudo ln -s /etc/nginx/sites-available/startpage /etc/nginx/sites-enabled/
  sudo rm /etc/nginx/sites-enabled/default

4. Test and restart Nginx:

::

  sudo nginx -t
  sudo systemctl restart nginx

5. Access your startpage:

Open [http://localhost](http://localhost) in Firefox and set it as your homepage.

Auto-start Nginx at Boot
------------------------

Nginx usually starts automatically after installation.  
To ensure it starts on boot:

::

  sudo systemctl enable nginx

---

Feel free to customize links and settings as needed!
