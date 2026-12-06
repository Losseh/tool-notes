# updates

```bash
# update apt, snap, cargo packages
update.sh
```

## cargo

```bash
# install cargo updater and its deps
sudo apt update
sudo apt install pkg-config libssl-dev build-essential
cargo install cargo-update
```

```bash
# Update all installed packages
cargo install-update -a

# Check which packages have updates
cargo install-update -l

# Update a specific package
cargo install-update package_name
```

## snap

```bash
sudo snap refresh
```
