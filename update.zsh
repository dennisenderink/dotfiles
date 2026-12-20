#!/usr/bin/env zsh

omz update

# Antigen must be updated before brew: upgrading zsh deletes the module
# files this running shell still needs, which breaks sourcing antigen.
cd $HOME/.dotfiles/lib/antigen && git checkout master && git pull
source $HOME/.dotfiles/lib/antigen/bin/antigen.zsh
source $HOME/.antigenrc
antigen update

brew update
brew upgrade
brew cleanup

mas upgrade

composer self-update
