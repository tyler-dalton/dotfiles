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
