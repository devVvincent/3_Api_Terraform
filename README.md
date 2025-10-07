# README - Projet Support 2_Api_CD

Ce projet est un projet support au projet **2_Api_CD**.

---

## Objectif du projet

- Fournir une instance EC2 Ubuntu (t3.micro) prête à accueillir l'API.
- Créer un Security Group pour autoriser l'accès SSH et HTTP sur le port 5000.
- Générer une clé SSH pour se connecter en toute sécurité à l'instance.
- Préparer l'environnement pour le déploiement de l'API via Docker.

---

## Technologies et outils utilisés

- **Terraform** : pour provisionner automatiquement l'infrastructure AWS.
- **AWS CLI** : pour gérer et configurer les ressources AWS.
- **SSH** : pour se connecter à l'instance EC2.
- **Docker et Docker Compose** : pour exécuter l'API de manière conteneurisée.
- **GitHub Container Registry** : pour héberger et récupérer l'image Docker de l'API.

---

## Ce qui a été fait dans le projet

- Création d'une instance EC2 Ubuntu t3.micro.
```sh
aws configure

terraform init
terraform plan
terraform apply
```
- Configuration d'un Security Group avec les ports nécessaires ouverts.
- Génération et utilisation d'une paire de clés SSH pour sécuriser l'accès.
```sh
ssh-keygen
ls -l ~/.ssh/
ssh -i ~/.ssh/nnn ubuntu@<IP_EC2>
```
- Installation de Terraform et AWS CLI dans le conteneur de développement.
- Connexion sécurisée à l'instance EC2 via SSH.
- Déploiement d'un conteneur Docker contenant l'API .NET 8 sur l'EC2.
```sh
sudo apt update && sudo apt upgrade -y
sudo apt install docker.io docker-compose -y
# ...
```
- Possibilité de nettoyer l'environnement avec `terraform destroy`, ce qui supprime automatiquement la VM et tous les services qui y sont exécutés (API, Docker).

---

## Points clés

- Le projet se concentre sur **l’infrastructure et le déploiement**, pas sur le développement de l’API.
- L’instance EC2 et son contenu sont **éphémères** et peuvent être recréés ou détruits facilement avec Terraform.
- Les images Docker hébergées en ligne restent intactes, même si l’EC2 est supprimée.
- Le projet est compatible avec la **Free Tier AWS** pour les tests.

---

## Résultat

- Une VM Ubuntu fonctionnelle sur AWS, sécurisée et prête à exécuter l'API.
- Une API .NET 8 conteneurisée accessible sur le port 5000 de l’instance.
- Infrastructure **reproductible et automatisée** grâce à Terraform.
