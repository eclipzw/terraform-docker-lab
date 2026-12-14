# Résultats des tests

## Déploiement

5 ressources créées avec Terraform.

## Répartition de charge

10 requêtes envoyées.

- Web1 : 5 réponses
- Web2 : 5 réponses

## Simulation de panne

Arrêt du conteneur web1.

- Web2 : 6 réponses sur 6
- Service toujours accessible

## Rétablissement

Redémarrage du conteneur web1.

- Web1 : 2 réponses
- Web2 : 4 réponses

## Vérification finale

terraform plan : No changes.

L'infrastructure correspond à la configuration.
