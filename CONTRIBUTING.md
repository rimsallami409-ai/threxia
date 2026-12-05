# Conventions

## Branches
- `main` : stable, protégée, modifiée uniquement par Pull Request
- `develop` : intégration
- `feature/<module>-<description>` (ex. `feature/bank-app-auth`)
- `fix/<description>`

## Commits (format Conventional Commits)
`feat: ...`, `fix: ...`, `docs: ...`, `test: ...`, `refactor: ...`, `chore: ...`

## Pull Requests
- Au moins une relecture par un autre membre
- Tests qui passent, pas de secret dans le code
- Toute modification du schéma d'événements passe par `docs/event_schema.md` et est validée par l'équipe

## Règles
- Aucun secret versionné (utiliser `.env`)
- Les étiquettes de vérité terrain ne vont jamais dans les événements, seulement dans `ground_truth`
- Horodatages en UTC
