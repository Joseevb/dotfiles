function bwu -d "Unlock Bitwarden for local terminal sessions"
    set -e BW_SESSION

    set -l session_file (__bw_session_file)
    if test $status -ne 0
        return 1
    end
    command rm -f -- "$session_file"

    if not type -q bw
        echo "bwu: Bitwarden CLI (bw) is not installed" >&2
        return 127
    end

    set -l session (command bw unlock --raw $argv)
    if test $status -ne 0; or test (count $session) -eq 0
        echo "bwu: Bitwarden unlock failed" >&2
        return 1
    end

    set -l temporary_file (mktemp "$XDG_RUNTIME_DIR/.bitwarden-session.XXXXXX")
    if test $status -ne 0
        echo "bwu: unable to create the runtime session file" >&2
        return 1
    end

    if not printf '%s\n' "$session" >"$temporary_file"
        command rm -f -- "$temporary_file"
        echo "bwu: unable to write the runtime session file" >&2
        return 1
    end

    command chmod 600 -- "$temporary_file"
    and command mv -f -- "$temporary_file" "$session_file"
    if test $status -ne 0
        command rm -f -- "$temporary_file"
        echo "bwu: unable to secure the runtime session file" >&2
        return 1
    end

    echo "Bitwarden session available to local terminal sessions."
end
