#!/bin/sh
set -e

for dir in storage bootstrap/cache; do
    if [ -d "$dir" ]; then
        chown -R www-data:www-data "$dir"
        chmod -R ug+rwX "$dir"
    fi
done

exec docker-php-entrypoint "$@"
