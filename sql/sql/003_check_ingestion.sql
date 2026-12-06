-- Vérification du nombre de lignes par run
SELECT run_id, count(*) AS lignes, min(ingested_at) AS debut
FROM velib_raw
GROUP BY run_id
ORDER BY debut;

-- Vérification de l'interrogation du JSON brut
SELECT external_id,
       json_value(payload, '$.num_bikes_available') AS velos_dispos,
       ingested_at
FROM velib_raw
FETCH FIRST 10 ROWS ONLY;