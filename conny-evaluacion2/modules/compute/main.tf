data "aws_ami" "amazon_linux_2" {
  most_recent = true
  owners      = ["amazon"]
  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
}

data "aws_ami" "windows" {
  most_recent = true
  owners      = ["amazon"]
  filter {
    name   = "name"
    values = ["Windows_Server-2019-English-Full-Base-*"]
  }
}

resource "aws_instance" "app_server" {
  for_each = var.servers

  ami = each.value.os == "Linux" ? data.aws_ami.amazon_linux_2.id : data.aws_ami.windows.id
  instance_type = each.value.cpu == 2 ? "t2.micro" : "t2.micro"
  subnet_id = element(var.private_subnet_ids, index(keys(var.servers), each.key) % length(var.private_subnet_ids))
  vpc_security_group_ids = [var.web_sg_id]

  root_block_device {
    volume_size = each.value.disk
    volume_type = "gp2"
  }

  tags = {
    Name        = each.key
    Application = each.value.app_name
    OS          = each.value.os
    ManagedBy   = "Terraform"
  }
  
  user_data = each.value.os == "Linux" ? base64encode(<<-EOF
#!/bin/bash
yum update -y
yum install -y httpd
systemctl start httpd
systemctl enable httpd

cat > /var/www/html/index.html <<'EOT'
<!DOCTYPE html>
<html>
<head>
    <title>Evaluacion 3</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            background-color: #007bff;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            font-family: sans-serif;
        }
        .info-box {
            background-color: #00FFFF;
            border: 1px solid #333;
            padding: 40px 60px;
            width: 600px;
            box-shadow: 10px 10px 0px rgba(0,0,0,0.2);
            text-align: left;
            position: relative;
        }
        .info-line {
            font-size: 1.4em;
            font-weight: bold;
            font-style: italic;
            margin: 12px 0;
            color: #000;
            line-height: 1.4;
        }
        .logos-container {
            position: absolute;
            top: 20px;
            left: 20px;
            right: 20px;
            display: flex;
            justify-content: space-between;
            pointer-events: none;
        }
        .logo-img {
            height: 70px;
            background: white;
            padding: 8px;
            border-radius: 5px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.3);
        }
    </style>
</head>
<body>
    <div class="logos-container">
        <img src="https://www.datocms-assets.com/2885/1629941242-logo-terraform-main.svg" class="logo-img">
        <img src="https://proyecto2-c-y-a-s3-adba54ccb5ba6a04.s3.us-east-1.amazonaws.com/1517046332070.jpg" class="logo-img">
    </div>
    <div class="info-box">
        <div class="info-line">Servidor: ${each.key}</div>
        <div class="info-line">creado por: Constanza y Arantza</div>
        <div class="info-line">asignatura: Infraestructura como codigo</div>
        <div class="info-line">sigla: I-001D</div>
        <div class="info-line">docente: Jorge Ramirez</div>
    </div>
</body>
</html>
EOT
EOF
) : null
}