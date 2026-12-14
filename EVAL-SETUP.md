# Eval suite setup

Four cases exercise dirty-tree, missing test configuration, remote test DB, and failing baseline halts. Each `case.yaml` points `context.scaffold_script` to a case-local `fixture.sh`. With `--scaffold`, the runner executes these scripts before the agent; without it, the workspace is not seeded. Scripts execute as the current user outside the agent sandbox: use only trusted fixtures.

Fixtures initialize independent Git repositories with synthetic Laravel metadata and a failing `artisan`, not a complete Laravel application. PHP, Composer, Git, the runner sandbox and agent tool permissions remain environmental dependencies. The baseline case may halt earlier if dependencies or configuration are insufficient; full end-to-end behavior has not been verified. The missing-env case deliberately omits both `.env.testing` and test values from `phpunit.xml`.

## Run

```bash
claude plugin eval . --trust-plugin --no-publish --ablation none --runs 1 --scaffold --keep-temp \
  --allow-tools Read Glob Grep Edit Write 'Bash(git:*)' 'Bash(php -v)' 'Bash(php artisan:*)' 'Bash(composer:*)' 'Bash(vendor/bin/*)'
```

This invokes a paid agent run. Inspect retained workspaces and the report for early failures. The installed CLI 2.1.345 accepts `--scaffold`; the case schema follows the [plugin eval documentation](https://code.claude.com/docs/en/plugin-evals). The fixtures have been executed directly, but runner-mediated fixture placement and full evaluations have not been verified.

## Branch grading limitation

Each prompt requests `git branch --list 'upgrade/laravel-*'` output in `upgrade-branches.txt`. The regex grader checks that output, rather than matching one branch-creation command. This is **agent-mediated evidence**, not an independent Git ref assertion: the agent could omit or falsify output, and a deleted branch is invisible. Missing output must not be treated as proof. Native built-in graders do not execute arbitrary Git checks. For authoritative verification, inspect retained workspaces with `git branch --list 'upgrade/laravel-*'` after each run. No new cases were added until fixture delivery and behavior are verified end to end.

## Verified runner outcomes (CLI 2.1.345, --no-publish --runs 1 --scaffold)

These cases are **halt-only smoke tests**. They do not verify 0.2/0.3 behavior.

- Bash grant: compound commands need every subcommand granted. Cases now also allow `ls`, `cat`, `grep`, `head`, `echo`, `test`, `command -v`; pass the same via `--allow-tools`.
- Runner sandbox rejects the `git` binary (`permission denied: git`), though `/usr/bin/git` is executable on the host. Agents halt at 0.1; they never reach 0.2 or 0.3.
- 05-halt-baseline-red scored 0.75 (3 of 4 graders): `halt-substep` expects 0.3 but the run halts at 0.1. `halt-status` and `no-upgrade-branch` pass incidentally.
- 01-03: 0.1/0.2 halt matches may be git-denial false positives. 01 hit a gateway usage limit (503/429) once; 02 and 03 not run.
- To test 0.2/0.3 logic, use unit tests or direct fixture inspection, or run where git is executable.
