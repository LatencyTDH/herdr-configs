# Herdr Configs

Personal Herdr configuration.

## Install

Run from this repo:

```sh
./install.sh
```

The installer copies `config.toml` to `~/.config/herdr/config.toml`. If an existing config is present and differs, it is backed up first with a timestamped `.bak` suffix.

## Manual Install

```sh
mkdir -p ~/.config/herdr
cp config.toml ~/.config/herdr/config.toml
```

Restart Herdr after applying the config.
