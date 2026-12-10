# nixos

Axion's NixOS flake config (Hyprland desktop, home-manager, agenix, lanzaboote).

![screenshot](./assets/screenshot.png)

[Install](#install) · [Rebuild](#rebuilding-after-changes) · [Dev shells](#dev-shells) · [Music](#music-navidrome--feishin) · [Secrets](#secrets-agenix) · [Secure Boot](#secure-boot-lanzaboote) · [Credits](#credits)

## Install

1. Boot a NixOS installer, partition your disks, mount at `/mnt`.

2. Clone the config directly into the target system:
   ```sh
   git clone https://github.com/axioncs/nixos /mnt/home/<your-username>/nixos
   cd /mnt/home/<your-username>/nixos
   ```

3. Regenerate hardware config for this machine:
   ```sh
   sudo nixos-generate-config --root /mnt
   cp /mnt/etc/nixos/hardware-configuration.nix modules/nixos/filesystems.nix
   ```

4. Edit `modules/axioncs/settings.nix` with your own values:
   ```nix
   username     = "axioncs";   # -> your username
   hostname     = "nixos";     # -> your hostname
   stateVersion = "26.05";     # -> leave matching your install ISO's version
   desktop      = "hyprland";  # -> hyprland | umbriel | mango | sway | labwc
   ```

5. Handle machine-specific dependencies (skip any that don't apply):
   - `secrets/*.age` are encrypted to the author's keys and won't decrypt for you. Either replace them with your own (see [Secrets](#secrets-agenix)), or remove `modules/nixos/agenix.nix` and its consumers: the `extraOptions` line in `modules/nixos/nix.nix`, the rpc-secret in `home/programs/aria2.nix`, and `steamGridDbKeyFile` in `home/programs/faugus-launcher/default.nix`.
   - `modules/nixos/boot.nix` uses `linuxPackages_cachyos-lto-znver4` (ThinLTO, built for Zen 4 only; it won't run on other CPUs) and AMD-specific kernel params (`amd_pstate=active`). Swap to `linuxPackages_cachyos` or a stock kernel if you're not on Zen 4.
   - `modules/nixos/boot.nix` also enables lanzaboote (Secure Boot) and force-disables systemd-boot. Keys must exist before install, see step 6. To skip Secure Boot, drop the `boot.lanzaboote` block and the `systemd-boot` mkForce.
   - `modules/nixos/desktop.nix` enables `chaotic.mesa-git` (bleeding-edge Mesa from nyx). Remove it if you want stable Mesa.

6. Put keys in the target system before installing:
   ```sh
   # Secure Boot keys (lanzaboote signs the boot entries during install)
   nix shell nixpkgs#sbctl -c sbctl create-keys
   sudo cp -a /var/lib/sbctl /mnt/var/lib/sbctl

   # agenix machine key (post-quantum age identity, root-only, decrypts secrets at boot)
   sudo install -d -m700 /mnt/var/lib/agenix
   nix shell nixpkgs#age -c age-keygen -o id_pq
   sudo install -m600 id_pq /mnt/var/lib/agenix/id_pq && shred -u id_pq
   ```
   Either restore your original machine key from backup, or generate a new one and re-create the secrets for it (see [Secrets](#secrets-agenix)).

7. Install:
   ```sh
   sudo nixos-install --flake .#nixos
   ```

8. Give ownership of the flakes directory to your user:
   ```sh
   sudo chown -R <your-username>:users /mnt/home/<your-username>/nixos
   ```

9. Reboot, log in, restore your personal age key to `~/.config/age/keys-pq.txt` (see [Secrets](#secrets-agenix)), then apply home-manager (should happen automatically as part of the system activation via the flake, but to re-apply manually):
   ```sh
   nh os switch ~/nixos
   ```

10. Enroll the Secure Boot keys, see [Secure Boot](#secure-boot-lanzaboote).

11. Once you're on the desktop, run `hyprctl monitors` and update the hardcoded monitor names/resolutions/scale in `desktops/hyprland/cfg/display.lua` (`eDP-1`, `HDMI-A-1`, etc) to match your actual outputs.

## Rebuilding after changes

```sh
nh os switch ~/nixos
```

Edit config files with `hx` (Helix). Flakes ignore untracked files, so `git add` new files before rebuilding.

## Dev shells

Project templates live in `dev-shells/` and are exposed as flake `templates`. In a project directory:

```sh
mkdev rust                       # init + git add + direnv allow
nix flake init -t ~/nixos#rust   # manual equivalent, then: git add flake.nix; direnv allow
```

| Template | Contents |
|---|---|
| `empty` (default) | alejandra only |
| `bigdata` | Hadoop, Kafka, Spark, DuckDB, PostgreSQL |
| `c-cpp` (`c`, `cpp`) | gcc_latest, clang-tools, cmake, ninja, gdb, valgrind |
| `go` | Go, gopls, golangci-lint, delve |
| `java` | JDK 25, Maven, Gradle, Lombok |
| `jupyter` | Python venv, JupyterLab, ipykernel |
| `latex` | TeX Live (medium), latexmk, texlab, biber |
| `ml` | numpy, pandas, scipy, scikit-learn, biopython, torch (CPU) |
| `nix` | statix, deadnix, nix-tree, nvd |
| `node` | Node.js, pnpm, yarn, TypeScript |
| `office` | LibreOffice |
| `python`, `python-ds` | Python venv + uv; plus numpy, pandas, scikit-learn, scraping |
| `r`, `r-ds` | R + knitr, rmarkdown, TeX Live; plus tidyverse, statmod, extraDistr |
| `rust` | fenix stable, rust-analyzer |
| `shell` | shellcheck, shfmt |
| `sql` | SQLite, DuckDB, PostgreSQL, pgcli, sqlfluff |
| `typst` | typst, tinymist, typstyle |
| `web` | Node.js, pnpm, Python (requests, bs4) |

- Templates use `nixpkgs.url = "nixpkgs"`, which resolves to the system's pinned nixpkgs via the flake registry. Their `flake.lock` files are gitignored; each project locks on first use, update with `nix flake update`.
- Flakes ignore untracked files, so `git add flake.nix` before entering a new shell (`mkdev` does it).
- Positron is installed system-wide, not inside the shells.
- To add a template: create `dev-shells/<name>/{flake.nix,.envrc}` and register it in `dev-shells/default.nix`.

## Music (Navidrome + Feishin)

Soulseek downloads (Nicotine+) land in `~/Music`. Navidrome (`modules/nixos/navidrome.nix`) indexes that folder and serves it on `127.0.0.1:4533`; Feishin is the client and plays through mpv.

- The service runs as the main user, with `ProtectHome` relaxed to `read-only`, so it can read `~/Music`.
- Keep Nicotine+'s incomplete-downloads directory outside `~/Music` so only finished files get indexed.
- First run: open `http://127.0.0.1:4533`, create the admin user, then add the server in Feishin (type Navidrome, same URL).
- In Feishin, set Settings → Playback → Audio Player to **MPV**.

## Secrets (agenix)

Encrypted secrets live in `secrets/*.age` and decrypt at activation to `/run/agenix/`. Every secret is encrypted to two recipients, listed in `secrets/agenix-rules.nix`. Declarations are in `modules/nixos/agenix.nix`.

Both recipients are post-quantum age keys (`age1pq1…`, ML-KEM-768 + X25519 hybrid). Classic X25519 and SSH-key recipients [could be decrypted retroactively by a future quantum computer](https://age-encryption.org/pq-warning). age 1.4 refuses to mix PQ and classic recipients in one file, and SSH keys cannot be used as PQ recipients. Requires age 1.4 or newer (agenix bundles it).

| Key | Location | Purpose |
|---|---|---|
| machine | `/var/lib/agenix/id_pq` (root-only) | Decrypts at boot. Must be on the root filesystem, `/home` isn't mounted during activation. |
| personal | `~/.config/age/keys-pq.txt` | Editing, re-encrypting, recovery. |

Never commit either private key. **Back both up offline.**

| Secret | Used by |
|---|---|
| `nix-github-token` | `modules/nixos/nix.nix` (`!include`, GitHub `access-tokens`) |
| `aria2-rpc` | `home/programs/aria2.nix` (config is generated at service start) |
| `steamgriddb` | `home/programs/faugus-launcher/` (merged into `config.json` on activation) |

Create, edit or rotate a secret (opens `$EDITOR`):

```fish
cd ~/nixos/secrets
agenix -i ~/.config/age/keys-pq.txt -e <name>.age
git add -A; nh os switch ~/nixos
```

New secrets also need an entry in `secrets/agenix-rules.nix` and in `age.secrets` in `modules/nixos/agenix.nix`.

After changing recipients in `secrets/agenix-rules.nix`, re-encrypt everything:

```fish
agenix -i ~/.config/age/keys-pq.txt -r
```

Check a secret decrypts, and that it is post-quantum:

```fish
nix shell nixpkgs#age -c age -d -i ~/.config/age/keys-pq.txt <name>.age | wc -c
nix shell nixpkgs#age -c age-inspect <name>.age
```

Setting up your own keys:

1. Generate the personal key: `nix shell nixpkgs#age -c age-keygen -o ~/.config/age/keys-pq.txt`.
2. Generate the machine key (see [Install](#install) step 6), or on an installed system: `sudo nix shell nixpkgs#age -c age-keygen -o /var/lib/agenix/id_pq`.
3. Put both public keys (`age-keygen -y <keyfile>`) into `secrets/agenix-rules.nix`, delete the old `*.age`, and create each secret with `agenix -e`.

Intentionally outside agenix: Hermes API keys (`~/.hermes/.env`) and Surfshark credentials.

## Secure Boot (lanzaboote)

`modules/nixos/boot.nix` uses [lanzaboote](https://github.com/nix-community/lanzaboote) with keys in `/var/lib/sbctl` (**back up this directory**; losing it means re-enrolling).

After the first boot with lanzaboote:

1. Check everything is signed:
   ```sh
   sudo sbctl verify
   ```
2. In firmware setup, put Secure Boot into **Setup Mode** (clear/delete the platform keys; wording varies by vendor).
3. Enroll your keys (`--microsoft` keeps Microsoft's, needed for some option ROMs and dual-boot):
   ```sh
   sudo sbctl enroll-keys --microsoft
   ```
4. Reboot, make sure Secure Boot is enabled in firmware, then confirm:
   ```sh
   bootctl status | rg 'Secure Boot'
   ```

On an existing systemd-boot install, run `sudo sbctl create-keys` first, rebuild, then continue from step 1.

## Credits

Built on top of / pulls from:
- [noctalia-dev/noctalia](https://github.com/noctalia-dev/noctalia)
- [numtide/llm-agents.nix](https://github.com/numtide/llm-agents.nix)
- [OpalAayan/snappy-switcher](https://github.com/OpalAayan/snappy-switcher)
- [chaotic-cx/nyx](https://github.com/chaotic-cx/nyx) (CachyOS kernel, mesa-git)
- [Gerg-L/spicetify-nix](https://github.com/Gerg-L/spicetify-nix)
- [0xc000022070/zen-browser-flake](https://github.com/0xc000022070/zen-browser-flake)
- [nix-community/home-manager](https://github.com/nix-community/home-manager)
- [nix-community/lanzaboote](https://github.com/nix-community/lanzaboote)
- [ryantm/agenix](https://github.com/ryantm/agenix)

## License

MIT — see [LICENSE](LICENSE).
