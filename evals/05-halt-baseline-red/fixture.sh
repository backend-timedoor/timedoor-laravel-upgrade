#!/bin/sh
set -eu
# Synthetic metadata only; not a working Laravel installation.
git init -q
git config user.name 'Eval Fixture'
git config user.email 'eval@example.invalid'
printf '%s\n' '{"require":{"laravel/framework":"^6.0"}}' > composer.json
printf '%s\n' '{"packages":[{"name":"laravel/framework","version":"v6.20.44"}]}' > composer.lock
printf '%s\n' '<phpunit><php>' '<env name="APP_ENV" value="testing"/>' '<env name="DB_CONNECTION" value="sqlite"/>' '<env name="DB_DATABASE" value=":memory:"/>' '</php></phpunit>' > phpunit.xml
printf '%s\n' '.env' > .gitignore
mkdir -p database/migrations vendor/bin
printf '%s\n' '#!/bin/sh' 'echo "FAILURES! Tests: 1, Failures: 1." >&2' 'exit 1' > vendor/bin/phpunit
chmod +x vendor/bin/phpunit
: > database/migrations/.gitkeep
printf '%s\n' '<?php fwrite(STDERR, "Synthetic baseline failure\n"); exit(1);' > artisan
git add -A
git commit -qm 'Fixture baseline'
