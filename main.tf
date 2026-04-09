
terraform {
  required_version = ">= 1.4.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0.0"
    }
  }
}

provider "aws" {
  region = "sa-east-1"
}

data "http" "my_public_ip" {
  url = "https://ipv4.icanhazip.com"
}

# Tratamento para garantir que o IP venha limpo (sem quebras de linha)
locals {
  my_ip = "${chomp(data.http.my_public_ip.response_body)}/32"
}

resource "aws_security_group" "server" {
  name        = "access_from_me_only"
  description = "Permite todo trafego vindo apenas do meu IP atual"

  # Regra de Entrada (Ingress)
  ingress {
    description      = "Acesso total do meu IP"
    from_port        = 0
    to_port          = 0
    protocol         = "-1" # -1 significa todos os protocolos
    cidr_blocks      = [local.my_ip,"187.72.53.89/32"]
  }

  # Regra de Saída (Egress) - Geralmente liberada para a internet
  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "server" {
  ami           = "ami-06a73f9d93a3879b5"
  instance_type = "t3.small"
  key_name      = "chave"
  vpc_security_group_ids = [aws_security_group.server.id]

  tags = { Name = "server" }

  provisioner "local-exec" {
    command = "ANSIBLE_HOST_KEY_CHECKING=False ansible-playbook -i ${self.public_ip}, --private-key ~/.ssh/aws.pem -u ec2-user deploy.yml"
  }
}
