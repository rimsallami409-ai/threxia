# Architecture

```
[Simulateur de trafic + attaques] --> [Application bancaire (FastAPI)]
                                              | logs JSON
                                              v
                                  [Ingestion / normalisation]
                                              |
                                              v
                                       [PostgreSQL]
                          +-------------------+-------------------+
                          v                   v                   v
                  [Détection ML]      [Corrélation / graphe]   [Dashboard]
                          +---------+---------+                   ^
                                    v                             |
                          [Système multi-agents] --> [Alertes + réponse validée admin]
```

Règle : seule l'ingestion écrit les événements normalisés ; les autres modules les lisent.

## Choix techniques
FastAPI, PostgreSQL, scikit-learn/XGBoost/SHAP, NetworkX, LangGraph, Streamlit/Plotly, Docker Compose.
LLM : à trancher (API ou modèle local).
