define-command -hidden lean-symbols-update-expansion %{
    evaluate-commands %sh{
        if [ "$kak_opt_filetype" = lean ]; then
            printf 'set-option window kakounicode_auto_expand true\n'
        else
            printf 'set-option window kakounicode_auto_expand false\n'
        fi
    }
}

hook global WinDisplay .* %{ lean-symbols-update-expansion }
hook global BufSetOption filetype=.* %{ lean-symbols-update-expansion }
