# Copy an OpenCode file reference for the current selection.
define-command oc -params 0 -docstring "copy OpenCode reference for the selection" %{
    exec %sh{
        [ -n "$kak_buffile" ] || exit 0

        anchor=${kak_selection_desc%,*}
        cursor=${kak_selection_desc#*,}
        start_line=${anchor%%.*}
        end_line=${cursor%%.*}

        if [ "$start_line" -gt "$end_line" ]; then
            tmp=$start_line
            start_line=$end_line
            end_line=$tmp
        fi

        file=$(realpath --relative-to="$PWD" -- "$kak_buffile" 2>/dev/null) ||
            file=$kak_buffile
        printf '@%s#%s-%s' "$file" "$start_line" "$end_line" |
            wl-copy >/dev/null 2>&1 &
    }
}
