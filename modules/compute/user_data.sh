#!/bin/bash
dnf install -y nginx
cat > /usr/share/nginx/html/index.html <<'HTML'
<!DOCTYPE html>
<html>
<head>
<title>Project-03 Terraform on AWS</title>
<style>
body{font-family:Arial;background:#0f172a;color:#e2e8f0;display:flex;align-items:center;justify-content:center;height:100vh;margin:0}
.card{background:#1e293b;padding:40px 60px;border-radius:12px;text-align:center}
h1{color:#38bdf8}
</style>
</head>
<body>
<div class="card">
<h1>AWS Infrastructure Automation</h1>
<p>Provisioned with <b>Terraform</b> &amp; deployed via <b>GitHub Actions</b></p>
<p>Name: ${name} | Environment: ${environment}</p>
</div>
</body>
</html>
HTML
systemctl enable --now nginx
