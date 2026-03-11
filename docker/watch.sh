#!/bin/bash
docker compose exec db bash -c 'while sleep 10; do du -shc ~postgres/data/pg_wal/*; done'
