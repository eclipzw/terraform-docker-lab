# Terraform Docker Lab

J'ai réalisé ce projet pour découvrir Terraform et apprendre à déployer une infrastructure automatiquement.

## Fonctionnement

L'infrastructure est composée de deux serveurs web Nginx et d'un reverse proxy. Les trois conteneurs communiquent sur un réseau Docker.

Le reverse proxy répartit les requêtes entre les deux serveurs.

## Technologies utilisées

- Terraform
- Docker
- Nginx

## Lancement

    terraform init
    terraform plan
    terraform apply

Le service est accessible sur http://127.0.0.1:8090

La configuration par défaut est prévue pour Docker Desktop sous Windows.

## Tests

J'ai testé la répartition des requêtes entre les deux serveurs, puis arrêté volontairement un conteneur pour vérifier que le service restait accessible.

J'ai ensuite redémarré le conteneur et vérifié que Terraform ne détectait aucune différence avec ma configuration.

## Arrêt de l'infrastructure

    terraform destroy

## Ce que j'ai appris

Ce projet m'a permis de découvrir l'Infrastructure as Code, la gestion des conteneurs avec Terraform et le fonctionnement d'un load balancer.
