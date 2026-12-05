# Scénarios d'attaque (MVP)

| Scénario | Séquence | MITRE ATT&CK | Variantes |
|---|---|---|---|
| Force brute | Nombreux login_failed depuis une IP, puis login_success | T1110 | simple / discrète |
| Prise de contrôle de compte | Nouvelle IP, password_changed ou profile_updated, beneficiary_added | T1078 | simple / discrète |
| Transaction suspecte | Montant inhabituel, heure atypique, nouveau bénéficiaire | T1657 | simple / discrète |
| Accès non autorisé | access.denied répétés, endpoints d'un autre client | T1190 / T1087 | simple / discrète |

À détailler : paramètres (nombre de tentatives, rythme, IP), durée, ratio normal/attaque.
