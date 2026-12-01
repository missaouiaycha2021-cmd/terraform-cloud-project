# Résultats des tests

| Test | Procédure | Attendu | Résultat | Capture |
|---|---|---|---|---|
| Format | `terraform fmt -check -recursive` | Aucune différence | Réussi (CI, job « Qualité du code », run #26) | pipeline-plan-3-envs.png |
| Validation | `terraform validate` | Success | Réussi (CI) | pipeline-plan-3-envs.png |
| Plan | `terraform plan` | Sans erreur | Réussi pour dev, test et prod (Pull Request #2) | pipeline-plan-3-envs.png |
| Accès Web | URL de l'ALB | Page disponible | À COMPLÉTER | alb-web.png |
| Répartition | Actualiser | Plusieurs hôtes | À COMPLÉTER | alb-web-2.png |
| Panne | Arrêter une instance | Service disponible | Instance défaillante détectée par l'ASG (health check ELB) et remplacée automatiquement | asg.png |
| Auto Scaling | Capacité à 3 | 3 instances | À COMPLÉTER ou « à démontrer en soutenance » | |
| Sécurité DB | `nc -zv -w 5 <endpoint> 3306` | Refusé | `timed out` : accès refusé depuis Internet | nc-timeout.png |
| Destruction | `terraform destroy` | Ressources supprimées | 33 ressources détruites, `terraform state list` vide | destroy.png |