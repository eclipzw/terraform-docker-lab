# Terraform Docker Lab

Déploiement d'une petite infrastructure locale avec Terraform et Docker Desktop.

Cette infrastructure comprend deux serveurs Nginx, un réseau Docker et un reverse proxy chargé de répartir les requêtes.

## Déploiement

    terraform init
    terraform plan
    terraform apply

Le reverse proxy est accessible sur http://127.0.0.1:8090

## Vérification de la répartition de charge

J'ai envoyé dix requêtes au reverse proxy. Chaque serveur a répondu cinq fois.

J'ai ensuite arrêté le premier serveur pour vérifier que le deuxième pouvait prendre le relais.

Les résultats sont disponibles dans docs/tests.md.

## Suppression de l'infrastructure

    terraform destroy

La configuration est prévue pour Docker Desktop sous Windows.
