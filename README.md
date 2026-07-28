# noctalia v5

Hyprland + Noctalia + infinite desktop canvas.

## Dependencies

- hyprland
- noctalia-shell
- kitty
- gtk-layer-shell
- python, python-evdev, jq (for infinite desktop scripts)

## Install

\`\`\`bash
git clone https://github.com/<username>/dotfiles.git
cd dotfiles
./install.sh
sudo usermod -aG input $USER
sudo reboot
\`\`\`

Existing configs are backed up automatically before symlinking.
