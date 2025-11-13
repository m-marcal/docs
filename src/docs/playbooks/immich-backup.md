# Immich Disaster Recovery
Based on the official Immich documentation: [Backup & Restore](https://docs.immich.app/administration/backup-and-restore/)

* Destroy all containers:
    ``` bash
    docker compose down -v # CAUTION! Nuke everything!
    ```

* Update containers
    ``` bash
    docker compose pull
    ```

* Create Docker containers for Immich apps without running them
    ``` bash
    docker compose create
    ```

* Start Postgres server
    ``` bash
    docker start immich_postgres
    ```

* Wait for Postgres server to start up
    ``` bash
    sleep 10
    ```

* Restore Backup
    ``` bash
    gunzip --stdout "/mnt/data/immich-upload/backups/{BACKUP_VERSION}" \
    | sed "s/SELECT pg_catalog.set_config('search_path', '', false);/SELECT pg_catalog.set_config('search_path', 'public, pg_catalog', true);/g" \
    | docker exec -i immich_postgres psql --dbname=postgres --username=postgres  # Restore Backup
    ```

* Start containers
    ``` bash
    docker compose up -d
    ```