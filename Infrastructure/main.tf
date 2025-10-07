# 1. Spécifie le provider AWS
provider "aws" {
  region = "us-east-1"  # Région où sera créée la VM
}

# 2. Crée une clé SSH pour te connecter à la machine
resource "aws_key_pair" "my_key" {
  key_name   = "my-key"
  public_key = file("~/.ssh/id_ed25519.pub")  # Chemin vers ta clé publique
}

# 3. Crée un groupe de sécurité (firewall)
resource "aws_security_group" "my_sg" {
  name        = "allow_ssh_http"
  description = "Allow SSH and HTTP"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]  # Autorise SSH depuis n'importe où (à sécuriser en prod)
  }

  ingress {
    from_port   = 5000
    to_port     = 5000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]  # Autorise HTTP depuis n'importe où
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"  # Tout le trafic sortant
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# 4. Crée la machine EC2
resource "aws_instance" "ubuntu_instance" {
  ami           = "ami-0360c520857e3138f"
  instance_type = "t3.micro"
  key_name      = aws_key_pair.my_key.key_name
  security_groups = [aws_security_group.my_sg.name]

  tags = {
    Name = "Terraform-EC2-Ubuntu"
  }
}

# 5. Récupère l'Ip pour la connexion SSH
output "public_ip" {
  value = aws_instance.ubuntu_instance.public_ip
  description = "Adresse IP publique de l'instance EC2"
}

