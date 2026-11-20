zellij_folder_title() {
    [[ -n "$ZELLIJ" && -n "$ZELLIJ_PANE_ID" ]] || return 0
    setopt localoptions pipefail
    local tab_id
    tab_id=$(zellij action list-panes --tab --json |
        jq -er --arg pane "$ZELLIJ_PANE_ID" \
            '.[] | select(.is_plugin == false and (.id | tostring) == $pane) | .tab_id') || {
        print -u2 -- "zellij_folder_title: unable to find this pane's tab"
        return 1
    }
    zellij action rename-tab --tab-id "$tab_id" -- "${PWD:t}"
}

autoload -Uz add-zsh-hook
add-zsh-hook precmd zellij_folder_title
