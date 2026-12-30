# shellcheck shell=bash
# =============
# SSH VISUAL INTEGRATION - tld 12.29.26
# =============

[[ "${TERM_PROGRAM:-}" == "ghostty" ]] || return 0

__zeus_ssh_init() {
    local status=$?

    # Prevent duplicate wrapping.
    if declare -F __zeus_ssh_original >/dev/null; then
        return "$status"
    fi

    if ! declare -F ssh >/dev/null; then
        return "$status"
    fi

    # Preserve Ghostty's original SSH function.
    eval "$(declare -f ssh | sed '1s/^ssh /__zeus_ssh_original /')"

    ssh() {
        if [[ ! -t 0 || ! -t 1 ]]; then
            __zeus_ssh_original "$@"
            return $?
        fi

        local status

        # Apply remote-session background.
        printf '\033]11;#302820\007'
        printf '\033]2;SSH\a'

        # Preserve native Ghostty SSH behavior.
        __zeus_ssh_original "$@"
        status=$?

        # Restore the configured terminal background.
        printf '\033]111\007'

        return "$status"
    }

    return "$status"
}

# Defer initialization until Ghostty has defined its SSH function.
if [[ "$(declare -p PROMPT_COMMAND 2>/dev/null)" == "declare -a "* ]]; then
    if [[ ";${PROMPT_COMMAND[*]};" != *";__zeus_ssh_init;"* ]]; then
        PROMPT_COMMAND+=(__zeus_ssh_init)
    fi
else
    PROMPT_COMMAND="${PROMPT_COMMAND:+${PROMPT_COMMAND};}__zeus_ssh_init"
fi
