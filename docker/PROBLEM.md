# `pg_wal` files are not cleaned up because the `analytics` replication falls indefinitely behind

Steps to reproduce:

1. Clone this repo, go to the `docker` dir
2. `cp .env.example .env`
3. `sh utils/generate-keys.sh` (confirm)
4. `docker compose up -d`
5. `./watch.sh`
6. Let that running 5-10 minutes, observe how the `pg_wal` size increases.
7. `./show-problem.sh`
8. See that the `analytics` replication slot has fallen behind a lot.
9. `docker compose restart analytics`
10. `./watch.sh`
11. Wait about 30 seconds for the `checkpoint_timeout` to elapse and see that `pg_wal` segments get purged.

The `patch.sh` file adjusts some parameters during `db` container startup to exacerbate the problem by making it quicker.

