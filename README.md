# .dotfiles

Personal dotfiles for macOS development. No Oh My Zsh — just plain Zsh configuration modules, Homebrew package management via Brewfile, WezTerm terminal config, and utility scripts.

## Structure

| Path | Purpose |
|------|---------|
| `Brewfile` | Declarative Homebrew package list (formulae + casks) |
| `zsh-config/` | Zsh configuration modules (sourced in order by `.zshrc`) |
| `symlinks/` | Symlink sources for `~/.zshrc`, `~/.gitignore`, `~/.vimrc` |
| `config/wezterm/` | WezTerm terminal configuration |
| `bin/` | Installer and update scripts |
| `post-install/` | Post-bootstrap setup (shell, Node, Java) |
| `updates/` | System update scripts |
| `assets/` | Screenshots |

## Quick start

```sh
git clone git@github.com:sundayoyeniyi/.dotfiles.git ~/.dotfiles
~/.dotfiles/bin/symlink_installer.sh    # symlink configs into $HOME
~/.dotfiles/bin/system_installer.sh --all   # install everything
```

Review the scripts first — they install the tools, languages, and apps I use daily.

## Package management

Packages are managed through a `Brewfile` at the repo root. To add or remove a Homebrew-managed package, edit `Brewfile` and re-run:

```sh
bin/system_installer.sh --all
```

For granular control:

```sh
bin/system_installer.sh --formula   # install/upgrade formulae only
bin/system_installer.sh --casks     # install/upgrade casks only
bin/system_installer.sh --python        # install/upgrade global python packages (uv tools)
bin/system_installer.sh --uninstall # remove deprecated packages
bin/system_installer.sh --info      # show pending changes
```

Global Python CLI tools are managed as isolated `uv tool` environments by `GLOBAL_PYTHON_PACKAGES` in
`bin/system_installer.sh`. Graphify is installed from `graphifyy[terraform,sql]`, so its Terraform/HCL and SQL
tree-sitter parsers are available without a separate system `pip install`. Run `bin/system_installer.sh --python` to
install or reconcile those extras; `--all` includes the same step.

Global npm CLIs are managed through `GLOBAL_NPM_PACKAGES` in `bin/system_installer.sh`. Open Code Review is included
as the `@alibaba-group/open-code-review` package. It requires Git 2.41+ and Node.js 18+. Run
`bin/system_installer.sh --node` to install/update it, then verify with `ocr version` and
`ocr delegate preview --help`. Review Pilot uses delegation mode and does not require OCR provider credentials or
model configuration. The OCR CLI must be v1.9.0+ for Review Pilot's structured JSON integration.

## Zsh configuration

`.zshrc` is a thin entry point that sources `zsh-config/*.zsh` in order:

- **Options** — Zsh settings (`autocd`, `CORRECT`, etc.)
- **Environment** — PATH entries for Homebrew, NVM, jenv, Anaconda, uv, Ollama, IntelliJ, Gradle
- **Completions** — Homebrew Zsh completions
- **Aliases** — Git, Gradle, Docker, IDE, and script shortcuts
- **Prompt** — Custom prompt with Git status via `__git_ps1`

Secrets and proxy settings go in `zsh-config/` copies of `98-secrets.zsh.template` and `99-proxy.zsh.template` (for example `zsh-config/secrets.zsh` or `zsh-config/98-secrets.zsh`). Any `zsh-config/*secrets*.zsh` or `zsh-config/*proxy*.zsh` file is gitignored. Keep these files at mode 600.

## Java (Temurin + Corretto)

The Brewfile installs Temurin and Amazon Corretto 17, 21 and 25. `post-install/3-java-defaults.sh` registers them all with jenv, sets the global default to Corretto 21, and enables the jenv `export`, `gradle` and `maven` plugins (so `JAVA_HOME` follows the active version).

Pick a vendor per project (there are no bare `21`-style aliases):

```bash
jenv versions                  # list: temurin-21, corretto-21, temurin64-21.x.y, ...
jenv local corretto-21         # writes .java-version in the project
jenv global corretto-21        # default outside projects
jenv shell corretto-25         # current shell only
```

IntelliJ IDEA auto-detects every JDK under `/Library/Java/JavaVirtualMachines`. For a project, set File → Project Structure → SDK to the matching `temurin-N` or `amazon-corretto-N` entry and Gradle JVM to "Project SDK".

## WezTerm

Configuration lives in `config/wezterm/`. Features:

- Tokyo Night colour scheme, JetBrains Mono 18pt, ligatures
- Tab bar, pane splitting, workspace management
- Project launcher with workspace registry
- TradeAlpha workspace: 3-tab layout with Ollama, OpenCode, dev servers

## Symlinks

`bin/symlink_installer.sh` creates symlinks from the repo into `$HOME`:

| Source | Destination |
|--------|-------------|
| `symlinks/zshrc.symlink` | `~/.zshrc` |
| `symlinks/gitignore.symlink` | `~/.gitignore` |
| `symlinks/vimrc.symlink` | `~/.vimrc` |
| `config/wezterm/` | `~/.config/wezterm/` |

## Shell prompt

![shell prompt](assets/my-shell-prompt.png)

## Resources

- [ZSH](http://zsh.sourceforge.net)
- [holman dotfiles](http://zachholman.com/2010/08/dotfiles-are-meant-to-be-forked/)
- [dotfiles.github.io](https://dotfiles.github.io/)
