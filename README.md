# dotfiles

CachyOS:

```sh
git clone --recurse-submodules https://github.com/KubaJastrz/dotfiles.git ~/code/dotfiles
~/code/dotfiles/setup cachyos
```

macOS desktop:

```sh
git clone --recurse-submodules https://github.com/KubaJastrz/dotfiles.git ~/code/dotfiles
~/code/dotfiles/setup macos-user
```

macOS server:

```sh
git clone --recurse-submodules https://github.com/KubaJastrz/dotfiles.git ~/code/dotfiles
~/code/dotfiles/setup macos-server
```

`setup` installs packages and symlinks configs into `$HOME`. It skips existing paths that are not symlinks.

Machine-local settings go in `~/.zshrc.local` and `~/.aliasrc.local`. These files are not in git.
