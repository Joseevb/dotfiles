function bwsecret -d "Read a Bitwarden item field without persisting it" -a item field
    if test (count $argv) -ne 2
        echo "Usage: bwsecret ITEM_OR_ID FIELD" >&2
        return 2
    end

    set -l session_file (__bw_session_file)
    if test $status -ne 0
        return 1
    end

    if not test -r "$session_file"
        echo "bwsecret: run bwu first" >&2
        return 1
    end

    if not type -q bw
        echo "bwsecret: Bitwarden CLI (bw) is not installed" >&2
        return 127
    end

    set -l session (string collect <"$session_file")
    if test (count $session) -eq 0
        echo "bwsecret: runtime session is empty; run bwu again" >&2
        return 1
    end
    set -lx BW_SESSION "$session"

    if test "$field" = password
        command bw get password "$item"
        return $status
    end

    command bw get item "$item" | jq -r --arg field "$field" \
        '.fields[]? | select(.name == $field) | .value // empty'
end
