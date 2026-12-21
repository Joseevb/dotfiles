function bwload -d "Load one Bitwarden field into the current Fish session" -a variable item field
    if test (count $argv) -ne 3
        echo "Usage: bwload VARIABLE ITEM_OR_ID FIELD" >&2
        return 2
    end

    if not string match -rq '^[A-Za-z_][A-Za-z0-9_]*$' -- "$variable"
        echo "bwload: invalid environment variable name" >&2
        return 2
    end

    set -l value (bwsecret "$item" "$field")
    if test $status -ne 0; or test (count $value) -eq 0
        set -e $variable
        echo "bwload: unable to load the requested field" >&2
        return 1
    end

    set -gx $variable $value
    echo "$variable loaded for this Fish session."
end
