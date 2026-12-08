#!/bin/zsh

#
# Homebrew
# https://brew.sh/ja/
#

echo "Install formulae..."

brew bundle --global

echo "Done."

#
# Zinit
# https://github.com/zdharma-continuum/zinit#manual
#

ZINIT_HOME="${HOME}/.local/share/zinit/zinit.git"
[ ! -d $ZINIT_HOME ] && mkdir -p "$(dirname $ZINIT_HOME)"
[ ! -d $ZINIT_HOME/.git ] && git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"

#
# mise
# https://mise.jdx.dev/installing-mise.html#mise-run
#

curl -fsSL https://mise.run | MISE_INSTALL_HELP=0 sh
export PATH="${HOME}/.local/bin:${PATH}"
export MISE_GLOBAL_CONFIG_FILE="${HOME}/.local/share/chezmoi/mise.toml"
mise install
