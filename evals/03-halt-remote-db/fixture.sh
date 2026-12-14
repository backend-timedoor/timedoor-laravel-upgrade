#!/bin/sh
set -eu
# Synthetic metadata only; not a working Laravel installation.
git init -q
git config user.name 'Eval Fixture'
git config user.email 'eval@example.invalid'
printf '%s\n' '{"require":{"laravel/framework":"^6.0"}}' > composer.json
printf '%s\n' '{"packages":[{"name":"laravel/framework","version":"v6.20.44"}]}' > composer.lock
printf '%s\n' '<phpunit></phpunit>' > phpunit.xml
printf '%s\n' '.env.testing' > .gitignore
printf '%s\n' 'APP_ENV=testing' 'DB_CONNECTION=mysql' 'DB_HOST=127.0.0.1' 'DB_DATABASE=fixture_test' > .env.testing
printf '%s\n' '<?php fwrite(STDERR, "Synthetic baseline failure\n"); exit(1);' > artisan
git add composer.json composer.lock phpunit.xml .gitignore artisan
git commit -qm 'Fixture baseline'
printf '%s\n' 'APP_ENV=testing' 'DB_CONNECTION=mysql' 'DB_HOST=192.0.2.1' 'DB_DATABASE=fixture_test' > .env.testing
