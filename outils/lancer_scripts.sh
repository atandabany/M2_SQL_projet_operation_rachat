#!/bin/bash
# =============================================================================
# Lance, dans l'ordre, tous les scripts du projet rangés dans scripts/
# (00_referentiels.sql, 01_silver.sql, 02_fusion.sql, 03_gold.sql, 04_controles.sql).
#
# Exécuté automatiquement par le service « maj » à chaque « docker compose up -d »,
# une fois la base prête. Rien n'est effacé : les scripts doivent donc pouvoir être
# relancés (DROP ... IF EXISTS / CREATE OR REPLACE), comme l'exige l'énoncé.
#
# Chaque script est lancé avec ON_ERROR_STOP=1, comme le fera le correcteur :
# au premier script en erreur, on s'arrête et les suivants ne sont pas lancés.
#
# Pour voir le résultat : docker compose logs maj
# =============================================================================

nb_scripts=0

for f in /projet/scripts/0*.sql; do
    # Si aucun fichier ne correspond, bash garde le motif tel quel : on l'ignore.
    [ -e "$f" ] || continue
    nb_scripts=$((nb_scripts + 1))
    echo ">>> Lancement de $(basename "$f")"
    if ! psql -v ON_ERROR_STOP=1 --no-psqlrc -q -f "$f"; then
        echo "!!! ERREUR dans $(basename "$f") : les scripts suivants n'ont PAS été lancés."
        exit 1
    fi
done

if [ "$nb_scripts" -eq 0 ]; then
    echo ">>> Aucun script dans scripts/ pour l'instant : rien à lancer."
else
    echo ">>> OK : $nb_scripts script(s) exécuté(s) sans erreur."
fi
