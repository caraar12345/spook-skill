# Spook skill mirror

- `.claude-plugin/`, `plugins/` and `LICENSE.md` are copied from `frenck/spook` by `sync.sh`. Never edit them here: the next sync overwrites them.
- Everything else (`sync.sh`, the workflow, `README.md`) belongs to this repository.
- After changing `sync.sh`, run it twice: the second run must leave `git status` clean. Then run `claude plugin validate .`.
