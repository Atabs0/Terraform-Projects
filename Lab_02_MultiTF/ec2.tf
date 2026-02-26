resource "aws_instance" "web_server" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = aws_subnet.public_subnet.id
  vpc_security_group_ids      = [aws_security_group.web_sg.id]
  associate_public_ip_address = true
  key_name                    = aws_key_pair.generated_keypair.key_name
  tags = {
    Name = "WebServer"
  }
  user_data = <<-EOF
#!/bin/bash
yum update -y
yum install -y httpd
systemctl start httpd
systemctl enable httpd
cat << 'HTML' > /var/www/html/index.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Terraform Deployment Successful</title>
  <style>
    body {
      min-height: 100vh;
      margin: 0;
      display: flex;
      justify-content: center;
      align-items: center;
      background: linear-gradient(135deg, #0f2027, #203a43, #2fc9d4);
      font-family: Arial, sans-serif;
      color: white;
    }
    .card {
      padding: 40px;
      border-radius: 14px;
      background: rgba(255,255,255,0.08);
      text-align: center;
      box-shadow: 0 20px 40px rgba(0,0,0,0.3);
    }
  </style>
</head>
<body>
  <div class="card">
    <h1>🛡️ Terraform Deployment Successful 🛡️</h1>
    <p>EC2 provisioned via Terraform user data</p>
  </div>
</body>
</html>
HTML
EOF
}
