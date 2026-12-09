# Static Website Hosting on AWS EC2

A static portfolio page served by Nginx on an Ubuntu EC2 instance.

## Stack
AWS EC2, Ubuntu 24.04, Nginx, Bash, Git, Security Groups

## How it works
1. EC2 instance with a security group allowing SSH (22, my IP only) and HTTP (80)
2. `deploy.sh` installs Nginx (if missing), copies `index.html` to `/var/www/html`, validates the config with `nginx -t` and reloads Nginx
3. The site is available at `http://<public-ip>`

## Deploy
```bash
sudo apt update && sudo apt install -y git
git clone https://github.com/shindechaitanya013-code/ec2-static-website.git
cd ec2-static-website
./deploy.sh
```

## Updating the site
```bash
git pull && ./deploy.sh
```

## Monitoring
A CloudWatch alarm watches the web server's CPU utilization and sends an email through SNS
when the average exceeds 70% over 5 minutes. I tested it by generating CPU load with `yes`,
which moved the alarm from OK to In alarm and triggered the email.

## Screenshots
_Add: EC2 instance, security group rules, the site open in the browser._

## Challenges and Fixes
_Add 1-2 real problems you hit and how you fixed them (for example, the page timing out because port 80 was not open in the security group)._
