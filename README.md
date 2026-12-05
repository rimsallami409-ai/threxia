# THREXIA

Plateforme intelligente multi-agents de cybersécurité pour environnements bancaires :
application bancaire simulée + détection ML, corrélation, investigation par agents IA et réponse contrôlée.

## Démarrage rapide

```bash
cp .env.example .env      # puis modifier DB_PASSWORD
docker compose up --build
curl http://localhost:8000/health
```

## Structure

| Dossier | Rôle |
|---|---|
| `bank_app/` | Application bancaire simulée (FastAPI) |
| `attack_simulator/` | Scénarios d'attaque et trafic normal |
| `ingestion/` | Collecte et normalisation des logs |
| `detection/` | Features, modèles ML, XAI |
| `correlation/` | Graphe et reconstruction d'attaques |
| `agents/` | Agents IA et orchestration |
| `response/` | Alertes, validation admin, actions |
| `dashboard/` | Supervision |
| `db/` | Scripts SQL |
| `docs/` | Architecture, schéma d'événements, scénarios |

## Documentation

- [Architecture](docs/architecture.md)
- [Schéma d'événements](docs/event_schema.md)
- [Scénarios d'attaque](docs/attack_scenarios.md)
- [Contribuer](CONTRIBUTING.md)

> Projet académique : données fictives uniquement, aucune action de réponse sans validation d'un administrateur.
"test" 
