# Estimation des coûts

## Hypothèses
- Région us-east-1, tarification On-Demand, un environnement (dev)
- Durée de référence : 730 h/mois (fonctionnement continu)
- Source : AWS Pricing Calculator (calculator.aws), export du 01/12/2026
  (fichier : docs/estimation-aws-calculator.pdf)
- Estimation non contractuelle, hors taxes

## Ressources payantes
| Ressource | Configuration | $/mois |
|---|---|---|
| EC2 | 2 x t3.micro | 15,18 |
| RDS MySQL | db.t3.micro, Single-AZ, gp3 20 Go | 14,71 |
| Application Load Balancer | 1 ALB, trafic faible | 22,27 |
| IPv4 publiques | 3 (NAT + ALB sur 2 zones) | 10,95 |
| NAT Gateway | 1 passerelle, 10 Go/mois | 33,30 |
| S3 | 1 Go | 0,03 |
| **Total** | | **96,44** |

Note : le formulaire de la NAT contenait des valeurs par défaut pour
« Regional NAT Gateway » (5 passerelles, 3 zones, 0 Go). L'infrastructure
utilise une seule NAT Gateway classique ; le montant de 33,30 $ correspond à
celle-ci.

## Coût selon la durée
| Durée | Coût |
|---|---|
| 1 heure | ≈ 0,13 $ |
| 1 jour | ≈ 3,17 $ |
| 1 mois | 96,44 $ |
| Démonstration de 3 h | ≈ 0,40 $ |

## Ressources gratuites
VPC, sous-réseaux, Internet Gateway, tables de routage, Security Groups, IAM,
Target Group, listener, Launch Template, Auto Scaling Group,
subnet group, parameter group.

## Environnements
- dev et test : mêmes tailles, déployés puis détruits après les tests
- prod : non déployé (plan seulement) ; coût identique si mêmes paramètres

## Coût réel du projet
Budget Learner Lab consommé : À COMPLÉTER

## Stratégie d'économie
- destroy après chaque test
- prod validé par plan seulement
- une seule NAT Gateway, Multi-AZ désactivé
- instances t3.micro et db.t3.micro