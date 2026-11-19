# Save keystrokes when making scripts executable.
alias -- +x='chmod +x'

# Keep generated Python caches from cluttering the working tree.
alias pyclean='find "${PWD}" \( -name "*.py[cod]" -o -name "__pycache__" \) -exec rm -f -r {} +'

# Keep IPython on the interpreter selected by the active Python environment.
alias ipython='python3 -c "import IPython; IPython.terminal.ipapp.launch_new_instance()"'

# Avoid toolchain mismatches by using `clang` for `pyenv` builds.
alias pyenv='env CC=clang pyenv'

alias python='python3'

# Reduce keystrokes when navigating through nested directories.
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'

# Return to the previous directory without retyping its path.
alias -- -='cd -'

# Reduce accidental recursive deletions with confirmation and disabled correction.
alias rm='nocorrect rm -I -R'

# Make file types easier to distinguish in directory listings.
alias ls='ls --color=auto'

# Avoid missing hidden files or metadata during directory checks.
alias la='ls -l --almost-all --classify --human-readable --group-directories-first'

# Find relevant matches faster in command output.
alias grep='grep --color=auto'

# Keep running terminal work available after reconnecting to tmux sessions.
alias tm='tmux attach || tmux new-session'

# Avoid mouse capture and keep Midnight Commander readable in the terminal.
alias mc='source /usr/libexec/mc/mc-wrapper.sh --color --nomouse --skin=modarin256'

# Find memory pressure without spending extra resources on frequent refreshes.
alias htop='htop --no-mouse --delay=10 --sort-key=PERCENT_MEM'

# Avoid confusing new output with stale terminal contents.
alias dropout='printf "\\033c\\033[3J"'

# Find `PATH` problems before they affect command lookup.
alias paths='print -l -- ${(s/:/)PATH}'

# Verify the external address when diagnosing network connectivity.
alias myip='curl --disable --fail --silent --show-error https://checkip.amazonaws.com'

# Avoid newline-sensitive clipboard failures by copying a single-line value.
alias copyline='tr -d "\\n" | pbcopy'

# Restore a usable terminal after a program leaves its display or input mode altered.
alias r='reset'

# Add sortable timestamps to notes and filenames without manual formatting.
alias zetid='date "+%Y%m%d%H%M" | tr -d "\\n" | pbcopy'

alias open='xdg-open'

# Keep the familiar macOS clipboard command available on Fedora.
alias pbcopy='wl-copy'

# Avoid switching clipboard command names between Fedora and macOS.
alias pbpaste='wl-paste --no-newline'
