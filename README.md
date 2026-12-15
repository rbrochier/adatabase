Pour lancer le script :







````docker compose exec -T db psql -U ada -d adatabase < migration_down.sql
docker compose exec -T db psql -U ada -d adatabase < migration_up.sql
docker compose exec -T db psql -U ada -d adatabase < migration_down.sql
docker compose exec -T db psql -U ada -d adatabase < migration_up.sql 
````
