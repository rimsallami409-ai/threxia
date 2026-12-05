# Schéma d'événement commun (v0.1, à valider)

| Champ | Type | Description |
|---|---|---|
| event_id | UUID | Identifiant unique |
| timestamp | ISO 8601 UTC | Horodatage de l'événement |
| ingested_at | ISO 8601 UTC | Horodatage d'ingestion |
| source | enum | bank_app, network, simulator |
| event_type | string | Voir liste ci-dessous |
| user_id / account_id / session_id | string | Références fictives |
| ip, user_agent | string | Origine de la requête |
| outcome | enum | success, failure, denied |
| amount, currency | decimal, ISO 4217 | Pour les événements financiers |
| details | objet JSON | Champs spécifiques au type |

## Types (MVP)
auth.login_success, auth.login_failed, auth.logout, auth.password_changed, auth.mfa_failed,
account.created, account.profile_updated, account.beneficiary_added,
txn.transfer, txn.withdrawal, txn.balance_viewed,
access.denied, access.unauthorized_endpoint, network.flow (extension)

Les étiquettes (is_attack, attack_type) ne figurent jamais ici : table `ground_truth`.
