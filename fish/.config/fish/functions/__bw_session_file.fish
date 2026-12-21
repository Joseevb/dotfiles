function __bw_session_file
    if not set -q XDG_RUNTIME_DIR; or not test -d "$XDG_RUNTIME_DIR"
        echo "Bitwarden: XDG_RUNTIME_DIR is unavailable" >&2
        return 1
    end

    printf '%s\n' "$XDG_RUNTIME_DIR/bitwarden-session"
end
