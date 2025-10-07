# On part de l’image officielle .NET SDK 8
FROM mcr.microsoft.com/dotnet/sdk:8.0

# Installer les utilitaires pour useradd/groupeadd et bash
RUN apt-get update && apt-get install -y \
    passwd \
    bash \
    wget \
    unzip \
    curl \
    gnupg \
    lsb-release \
    openssh-client \
    && rm -rf /var/lib/apt/lists/*

# Créer un nouvel user pour le conteneur
RUN groupadd -g 1000 vscode \
    && useradd -u 1000 -g vscode -m -s /bin/bash vscode

# Installer Terraform
RUN wget -O- https://apt.releases.hashicorp.com/gpg | gpg --dearmor | tee /usr/share/keyrings/hashicorp-archive-keyring.gpg > /dev/null \
 && echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(lsb_release -cs) main" | tee /etc/apt/sources.list.d/hashicorp.list \
 && apt-get update && apt-get install -y terraform

# Installer AWS CLI v2
RUN curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip" \
 && unzip awscliv2.zip \
 && ./aws/install \
 && rm -rf awscliv2.zip aws

# Se connecte au nouvel user créer
USER vscode
WORKDIR /home/vscode
