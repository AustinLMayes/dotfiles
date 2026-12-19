# Homebrew
eval "$(/opt/homebrew/bin/brew shellenv)"

# Add ~/bin to PATH
export PATH="$HOME/bin:$PATH"

# RVM
export PATH="$GEM_HOME/bin:$HOME/.rvm/bin:$PATH"
[ -s "${HOME}/.rvm/scripts/rvm" ] && source "${HOME}/.rvm/scripts/rvm"

# JetBrains Toolbox
export PATH="$PATH:/Users/austinmayes/Library/Application Support/JetBrains/Toolbox/scripts"

# GitHub PAT for the Claude Code github plugin's MCP server (pulled from gh CLI)
if command -v gh >/dev/null 2>&1; then
  export GITHUB_PERSONAL_ACCESS_TOKEN="$(gh auth token 2>/dev/null)"
fi

# Load optional shared environment files
for file in ~/.path ~/.exports; do
  [ -r "$file" ] && [ -f "$file" ] && echo "Loading $file..." && source "$file"
done
unset file