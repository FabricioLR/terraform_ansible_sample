# AWS Infrastructure Automation: Terraform + Ansible
Este projeto é um laboratório prático para demonstrar a integração entre Terraform (Infraestrutura como Código) e Ansible (Gerenciamento de Configuração). O objetivo é provisionar uma instância EC2 na AWS e configurar automaticamente um servidor Nginx assim que a máquina estiver disponível.

## 🚀 Fluxo do Projeto
1. Terraform detecta seu endereço IP público atual dinamicamente.
2. Um Security Group é criado na AWS, permitindo acesso total apenas para o seu IP (segurança por whitelist).
3. Uma instância EC2 (Ubuntu/Amazon Linux) é provisionada na região sa-east-1 (São Paulo).
4. O Terraform utiliza um provisionador local-exec para disparar o Ansible Playbook imediatamente após a criação da instância.
5. O Ansible se conecta à instância via SSH e instala/configura o servidor Nginx.

## 🛠️ Tecnologias Utilizadas
- Cloud Provider: AWS (Amazon Web Services)
- IaC: Terraform >= 1.4.0
- Configuration Management: Ansible

## 📋 Pré-requisitos
Antes de começar, você precisará ter instalado em sua máquina:

- Terraform
- Ansible
- AWS CLI configurado com suas credenciais.
- Uma chave SSH (.pem) cadastrada na AWS e salva localmente em ~/.ssh/aws.pem.

## 🔧 Como Usar
Clone o repositório:
```
git clone https://github.com/FabricioLR/terraform_ansible_sample.git
cd terraform_ansible_sample
```

Inicialize o Terraform:
```
terraform init
```

Planeje e Aplique a infraestrutura:
```
terraform apply
```
Confirme digitando yes quando solicitado.

## 💡 Observações Técnicas (Dicas de Sucesso)
Para que este projeto funcione corretamente, aplicamos algumas técnicas importantes:

- Dynamic IP Whitelisting: Usamos o provedor http para buscar seu IP em tempo real (icanhazip.com), garantindo que você não precise editar o código manualmente toda vez que sua rede mudar.

- Provisionamento Local: O uso do local-exec permite uma automação "zero-touch", onde o provisionamento da infra e da aplicação ocorrem em um único comando.