#!/bin/sh
# Runs after serversideup-php's 50-laravel-automations.sh. The add-on runs as root (see
# the Dockerfile), so that script's `php artisan optimize` writes its caches as root.
# Since Livewire 4.4.13 (LaraPaper 0.52.0), view:cache also creates
# storage/framework/views/livewire/, and PHP-FPM (www-data) then can't compile a
# Livewire component there: the dashboard answered 500 ("tempnam(): file created in the
# system's temporary directory"). Hand what optimize wrote back to www-data, as in
# LaraPaper's own image, where it all runs as www-data.
set -e

APP_DIR="${APP_DIR:-/var/www/html}"

chown -R www-data:www-data "$APP_DIR/storage/framework" "$APP_DIR/bootstrap/cache"
