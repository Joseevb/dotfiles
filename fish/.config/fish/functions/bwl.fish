function bwl -d "Lock Bitwarden and remove the shared runtime session"
    if type -q bw
        command bw lock
        set -l lock_status $status
    else
        set -l lock_status 127
        echo "bwl: Bitwarden CLI (bw) is not installed" >&2
    end

    set -l session_file (__bw_session_file 2>/dev/null)
    if test -n "$session_file"
        command rm -f -- "$session_file"
    end

    set -e BW_SESSION
    return $lock_status
end
