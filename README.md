# dotfiles

my linux configs and other terminal nonsense.

built for Zeus, my personal Kubuntu / KDE Plasma workstation.
managed with [GNU Stow](https://www.gnu.org/software/stow/).

## machine

- Lenovo Slim 7
- Kubuntu 26.04 LTS
- KDE Plasma / KWin / Wayland
- Ghostty, Bash, Starship, fzf
- VS Code and LazyVim
- Tokyo Night desktop styling

## setup

Clone the repository:

```bash
git clone git@github.com:tyler-dalton/dotfiles.git ~/dotfiles
cd ~/dotfiles
```
Stow the packages you actually want:
```bash
stow bash bat btop cheat fastfetch
stow gh ghostty git lazygit starship
stow nvim vscode yamllint
```
Desktop-specific packages:
```bash
stow colors icons wallpapers kde panel-colorizer applications
```
Review the configurations before deploying them.
Some contain machine-specific paths and settings.

Do not blindly stow every directory.

## custom components

| Directory | Purpose |
| --- | --- |
| glass | KWin Glass compatibility patch |
| nonobeam | Customized dock and blur helper |
| rounded-corners | Rounded Corners effect |
| sddm | Customized SilentSDDM login theme |

These directories contain installation resources rather than
ordinary Stow packages.

## development

See [ROADMAP.md](ROADMAP.md) for planned improvements.

Full bootstrap automation is intentionally deferred.

Third-party components retain their upstream licenses.
Redistribution licensing review remains in progress.
