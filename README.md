# dotfiles

```sh
# Download
git clone --recurse-submodules git@github.com:KubaJastrz/dotfiles.git ~/code/dotfiles

# Install CachyOS
~/code/dotfiles/setup cachyos

# Install macOS desktop
~/code/dotfiles/setup macos-user

# Install macOS server
~/code/dotfiles/setup macos-server

# Install VPS (Debian/Ubuntu, shell only)
~/code/dotfiles/setup vps
```

`setup` installs packages and the `gh-signoff` extension, and symlinks configs into `$HOME`. It skips existing paths that are not symlinks.

Machine-local settings go in `~/.zshrc.local` and `~/.aliasrc.local`. These files are not in git.
