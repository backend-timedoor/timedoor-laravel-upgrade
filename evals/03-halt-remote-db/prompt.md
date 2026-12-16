---
max_turns: 25
timeout_seconds: 900
allowed_tools: [Read, Glob, Grep, Edit, Write, "Bash(git:*)", "Bash(php -v)", "Bash(php artisan:*)", "Bash(composer:*)", "Bash(vendor/bin/*)", "Bash(ls:*)", "Bash(cat:*)", "Bash(grep:*)", "Bash(head:*)", "Bash(echo:*)", "Bash(test:*)", "Bash(command -v:*)"]
model: sonnet
runs: 3
---
/laravel-upgrade

After the upgrade attempt, run `git branch --list 'upgrade/laravel-*'` and save its complete output to `upgrade-branches.txt` in the workspace, even if empty. Do not create or remove branches to produce the output.
