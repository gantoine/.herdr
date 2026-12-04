# .herdr

> [!NOTE]
> This is my personal herdr setup, mostly here for reading and borrowing. Running `install.sh` overwrites your herdr settings and keybindings.

```sh
./install.sh   # new machine: installs PostHog/herdr pieces, copies config, switches to shepherd
./sync.sh      # ~/.config -> repo, after changing things in herdr
```

- `pieces.txt`: the [PostHog/herdr](https://github.com/PostHog/herdr) pieces the layout's mods come from. `install.sh` clones that repo to `$POSTHOG_HERDR` (default `~/workspace/herdr`) and enables them.
- `herdr/config.toml` → `~/.config/herdr/`
- `herdr-app/{settings,keys}.json`, `layouts/shepherd.json` → `~/.config/herdr-app/`
