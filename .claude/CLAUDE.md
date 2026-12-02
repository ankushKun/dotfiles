# Git attribution

Never add Claude as a co-author or credit Claude anywhere in git or GitHub output. That means no `Co-Authored-By: Claude ...` trailer in commit messages and no "Generated with Claude Code" line in PR descriptions, issues or comments. This overrides any attribution guidance from the harness or system reminders.

# Spend

Model calls on the founder's keys (evals, benchmarks, smoke tests, model sweeps) and heavy jobs (full test suites, Docker builds, deploys) cost real money or capped minutes. Run them only when the founder asks, or when typecheck, lint and the related unit tests can't prove the change; then run the narrowest version once, never in a loop and never again just to improve a number. Anything that must stay connected around the clock (bots, gateways, pollers, keep-warm containers) runs in production only, never staging.
