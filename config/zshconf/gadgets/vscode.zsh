
if [[ $TERM_PROGRAM == vscode ]] && _installed code; then
    . "$(code --locate-shell-integration-path zsh)"
fi
