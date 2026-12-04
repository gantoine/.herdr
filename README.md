# .herdr

My herdr setup. The layout I use is `gantoine` (`cmd-shift-l`).

```sh
./install.sh   # new machine: installs PostHog/herdr pieces, copies config, switches to gantoine
./sync.sh      # ~/.config -> repo, after changing things in herdr
```

- `pieces.txt`: the [PostHog/herdr](https://github.com/PostHog/herdr) pieces the layout's mods come from. `install.sh` clones that repo to `$POSTHOG_HERDR` (default `~/workspace/herdr`) and enables them.
- `herdr/config.toml` → `~/.config/herdr/`
- `herdr-app/{settings,keys}.json`, `layouts/gantoine.json`, `themes/` → `~/.config/herdr-app/`
