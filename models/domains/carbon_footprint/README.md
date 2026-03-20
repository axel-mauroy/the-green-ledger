# Domain: Carbon Footprint

Ce domaine est responsable du suivi de la consommation d'énergie et du calcul de l'empreinte carbone associée.

## Bounded Contexts
- **Adapters (Incoming)**: `models/staging/usage/`
  - Adapte les données brutes de consommation en un format interne standardisé.
- **Core (Hexagon)**: `models/domains/carbon_footprint/`
  - Contient la logique de préparation et de nettoyage des données (filtrage des types inconnus).
  - Utilise des macros de domaine (`calculate_carbon_emission`) pour le calcul centralisé.
- **Ports (Outgoing)**: `models/marts/carbon_footprint/`
  - Fournit l'interface finale pour les consommateurs de données avec un contrat de données strict.

## Ubiquitous Language
- **Usage ID**: Identifiant unique technique d'un événement de consommation.
- **Energy Type**: Catégorie d'énergie (ELECTRICITY, FUEL, GAS, HYDROGEN).
- **Emission (kg CO2)**: Résultat calculé de l'impact carbone.
