if [ -z "$INTELLIJ_ENVIRONMENT_READER" ]; then
export PATH="/opt/homebrew/sbin:/opt/homebrew/bin:/usr/local/sbin:$HOME/.jenv/bin:$HOME/bin:/opt/homebrew/opt/ruby/bin:/opt/homebrew/lib/ruby/gems/3.4.0/bin:$HOME/.local/bin:$PATH"
export DOTFILES=$HOME/.dotfiles
export GPG_TTY=$(tty)
export HOMEBREW_NO_ANALYTICS=1

source $DOTFILES/lib/antigen/bin/antigen.zsh
source $HOME/.antigenrc

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

eval $(thefuck --alias)
eval "$(jenv init -)"

# Add PHP switcher function
switchphp() {
  VERSION="${1:-latest}"

  if [ "$VERSION" = "latest" ]
  then
    # set php to latest
    brew unlink php && brew link --force --overwrite php
  else
    # set php to version specified
    brew unlink php && brew link --force --overwrite php@$1
  fi
}

# Fix problem with Ansible, see: https://github.com/ansible/ansible/issues/32499
export OBJC_DISABLE_INITIALIZE_FORK_SAFETY=YES

# Digital Ocean
#export DIGITALOCEAN_TOKEN=$(cat $HOME/.do_pat.pers)
#export SPACES_ACCESS_KEY_ID=your-spaces-access-key-id
#export SPACES_SECRET_ACCESS_KEY=your-spaces-secret-access-key

# 1815
export DIGITALOCEAN_TOKEN=$(cat $HOME/.do_pat.1815)
export SPACES_ACCESS_KEY_ID=your-spaces-access-key-id
export SPACES_SECRET_ACCESS_KEY=your-spaces-secret-access-key
#export AWS_ACCESS_KEY_ID=your-aws-access-key-id
#export AWS_SECRET_ACCESS_KEY=your-aws-secret-access-key

#export AWS_ACCESS_KEY_ID=your-aws-access-key-id
#export AWS_SECRET_ACCESS_KEY=your-aws-secret-access-key

# VDS
#export DIGITALOCEAN_TOKEN=$(cat $HOME/.do_pat.vds)
#export SPACES_ACCESS_KEY_ID=your-spaces-access-key-id
#export AWS_ACCESS_KEY_ID=your-aws-access-key-id
#export SPACES_SECRET_ACCESS_KEY=your-spaces-secret-access-key
#export AWS_SECRET_ACCESS_KEY=your-aws-secret-access-key

# Scaleway
export SCW_ACCESS_KEY=your-scaleway-access-key
export SCW_SECRET_KEY=your-scaleway-secret-key
export SCW_DEFAULT_ORGANIZATION_ID=your-scaleway-organization-id
export SCW_DEFAULT_PROJECT_ID=your-scaleway-project-id

# pass
export PASSWORD_STORE_ENABLE_EXTENSIONS=true

# Anthropic
#export ANTHROPIC_API_KEY=

# New Relic
export NR_API_KEY=your-new-relic-api-key

# SSH
#alias ssh-add='ssh-add -t 1h'
#ssh-add
#ssh-add ~/.ssh/1815

# git
#alias gclean="git fetch -p && for branch in \$(git for-each-ref --format '%(refname) %(upstream:track)' refs/heads | awk '\$2 == \"[gone]\" {sub(\"refs/heads/\", \"\", \$1); print \$1}'); do git branch -D $branch; done"

# gcloud
#source /usr/local/Caskroom/google-cloud-sdk/latest/google-cloud-sdk/completion.zsh.inc
#source /usr/local/Caskroom/google-cloud-sdk/latest/google-cloud-sdk/path.zsh.inc
export PATH="/usr/local/opt/sqlite/bin:$PATH"
fi

# Lando
export PATH="/Users/denderink/.lando/bin:$PATH"; #landopath

alias ecs-exec="TERM=xterm-256color && php ~/Sites/roularta/ecs-exec/bin/ecs-exec"

# pnpm
export PNPM_HOME="/Users/denderink/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

# Scaleway CLI autocomplete initialization.
eval "$(scw autocomplete script shell=zsh)"
eval "$(direnv hook zsh)"

alias tdel='find ./ -type d -name ".terraform" -exec rm -rf {} +'

# bun completions
[ -s "/Users/denderink/.bun/_bun" ] && source "/Users/denderink/.bun/_bun"
