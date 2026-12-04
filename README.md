# .herdr

> [!NOTE]
> This is my personal herdr setup, mostly here for reading and borrowing.
>
> Running `install.sh` overwrites your herdr settings and keybindings.

```sh
./install.sh   # new machine: installs PostHog/herdr pieces, copies config, switches to shepherd
./sync.sh      # ~/.config -> repo, after changing things in herdr
```

`install.sh` clones [PostHog/herdr](https://github.com/PostHog/herdr) to `$POSTHOG_HERDR` (default `~/workspace/herdr`) and enables the pieces listed in `pieces.txt`, which provide the layout's mods. It then copies `herdr/config.toml` to `~/.config/herdr/`, and `herdr-app/settings.json`, `keys.json` and `layouts/shepherd.json` to `~/.config/herdr-app/`.
