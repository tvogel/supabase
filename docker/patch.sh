#!/bin/bash
awk -F '# PATCH' '{print $1} NF>1{exit}' /etc/postgresql-custom/wal-g.conf >/tmp/wal-g.conf
cat /tmp/wal-g.conf >/etc/postgresql-custom/wal-g.conf

cat <<EOF >>/etc/postgresql-custom/wal-g.conf
# PATCH
archive_timeout = 10s
archive_mode = on
archive_command = 'echo fake-archiving %f'
checkpoint_timeout = 30s
EOF
