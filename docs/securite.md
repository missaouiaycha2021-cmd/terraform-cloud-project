# Choix de sécurité

## Exigences et mise en œuvre

| Exigence | Mise en œuvre |
|---|---|
| ALB accepte HTTP depuis Internet | SG ALB : port 80 depuis 0.0.0.0/0 |
| Instances accessibles uniquement via l'ALB | SG applicatif : source = SG de l'ALB |
| Base accessible uniquement depuis les instances | SG base : source = SG applicatif, port 3306 |
| Base non publique | `publicly_accessible = false`, sous-réseaux sans route Internet |
| Aucun secret dans Git | Variable `sensitive`, `TF_VAR_db_password`, secrets GitHub, `.gitignore` |
| Chiffrement | RDS, EBS, buckets S3 et état Terraform |
| Accès administratif limité | Aucun SSH ouvert, pas d'IP publique sur les instances |
| IMDSv2 | `http_tokens = "required"` dans le Launch Template |
| IAM moindre privilège | `LabInstanceProfile` imposé par AWS Academy (limite documentée) |
| Buckets S3 privés | Blocage de l'accès public : bucket d'état (créé par le script) et bucket applicatif (module storage, activé dans dev) |
| État protégé | Versioning, chiffrement, verrouillage `use_lockfile` |
| Sorties contrôlées des instances | Egress limité aux ports 80, 443 et 3306 |
| Secrets du pipeline | `DB_PASSWORD` et clés AWS en secrets GitHub, valeurs masquées dans les journaux |

## Chaîne de confiance

Internet → ALB (80) → instances applicatives → base (3306)

## Limites connues

- Le mot de passe RDS passe par une variable `sensitive`, mais reste en clair dans l'état Terraform (bucket S3 chiffré et privé). Solution : `manage_master_user_password` avec Secrets Manager.
- Pas de HTTPS ni de WAF (perspectives).
- Pas d'OIDC pour le pipeline : non disponible avec le Learner Lab.
- IAM : `LabInstanceProfile` est imposé par AWS Academy, le moindre privilège ne peut pas être appliqué finement.