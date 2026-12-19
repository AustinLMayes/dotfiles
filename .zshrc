# Load shared interactive files
for file in ~/.aliases ~/.functions ~/.zsh_prompt; do
  [ -r "$file" ] && [ -f "$file" ] && echo "Loading $file..." && source "$file"
done
echo "Done loading interactive files."
unset file

# Shell behavior
setopt APPEND_HISTORY
setopt AUTO_CD
setopt CORRECT

# Case-insensitive globbing
unsetopt CASE_GLOB

# Completion
autoload -Uz compinit
compinit

# git alias + completion
alias g='git'
compdef g=git

# SSH host completion from ~/.ssh/config
if [ -e "$HOME/.ssh/config" ]; then
  _ssh_config_hosts() {
    local hosts
    hosts=(${(f)"$(grep '^Host ' ~/.ssh/config | grep -v '[?*]' | cut -d ' ' -f2-)"} )
    _describe 'hosts' hosts
  }
  compdef _ssh_config_hosts ssh scp sftp
fi

# defaults completion
compdef '_values "defaults domain" NSGlobalDomain' defaults

# killall completion
compdef '_values "apps" Contacts Calendar Dock Finder Mail Safari iTunes SystemUIServer Terminal Twitter' killall

autoload -Uz up-line-or-beginning-search
autoload -Uz down-line-or-beginning-search

zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search

bindkey '^[[A' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search
bindkey '^[OA' up-line-or-beginning-search
bindkey '^[OB' down-line-or-beginning-search

bindkey '^[^[[D' backward-word
bindkey '^[^[[C' forward-word
bindkey '^[b' backward-word
bindkey '^[f' forward-word
# option-backspace
bindkey '^[^?' backward-kill-word

KEYTIMEOUT=1
echo "Done setting up shell behavior and completion."

setopt no_equals no_nomatch
