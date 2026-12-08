#!/bin/zsh

#
# Homebrew
#

brew update
brew bundle --global --no-upgrade
brew upgrade --yes

#
# APM
#

apm update --global --yes

#
# mise
#

mise self-update --yes
mise install

#
# Zinit
#

zsh -c '. ~/.local/share/zinit/zinit.git/zinit.zsh && zinit update'
