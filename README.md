# Spook skill mirror

An unofficial mirror of the Home Assistant agent skill from [frenck/spook](https://github.com/frenck/spook), by Franck Nijhof. The full repository is too large for Claude.ai to add as a plugin marketplace, so this one holds only the plugin.

Add `caraar12345/spook-skill` as a marketplace, then install the `spook` plugin.

## How it stays up to date

[`sync.yaml`](.github/workflows/sync.yaml) runs `sync.sh` every day and commits when something changed. To sync now:

```bash
gh workflow run sync.yaml -R caraar12345/spook-skill
```

`.claude-plugin/`, `plugins/` and `LICENSE.md` are overwritten on every sync. Make changes to them upstream, not here.

The skill is MIT licensed, see [LICENSE.md](LICENSE.md).
