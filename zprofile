if [[ -x /opt/homebrew/bin/brew ]]; then
	eval "$(/opt/homebrew/bin/brew shellenv)"

	typeset -U path
fi

source "$HOME/.cargo/env"

export BAT_THEME="ansi"
export EDITOR="vim"
export FZF_DEFAULT_COMMAND="fd --hidden --follow --exclude=.git --type=file --color=always"
export FZF_DEFAULT_OPTS="--ansi"
export LANG="ja_JP.UTF-8"
export LC_MESSAGES=C
export LESSHISTFILE="-"
export NODE_REPL_HISTORY=""
export PNPM_HOME="$HOME/.local/share/pnpm"

export path=(
	"$PNPM_HOME/bin"
	"$HOME/.local/bin"
	"/opt/homebrew/opt/libpq/bin"
	"/Applications/Sublime Text.app/Contents/SharedSupport/bin"
	$path
)

if (( $+commands[go] )); then
	path=(${(@f)$(go env GOBIN)} $path)
fi
