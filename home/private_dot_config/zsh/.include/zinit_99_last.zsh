###  Zinit plugins which need to be loaded last template begin

# shellcheck disable=all
zinit --lucid for \
    --wait \
    --atload='!_zsh_autosuggest_start' \
    zsh-users/zsh-autosuggestions \
    --wait='1c' \
    --atinit='
        ZINIT[COMPINIT_OPTS]=-C
        local func
        for func in ${(k)functions[(I)_*]}; do
            [[ ${functions[$func]} == *"local -a fpath"*"autoload -X"* ]] && unfunction "$func"
        done
        zicompinit
        zicdreplay
    ' \
    zdharma-continuum/fast-syntax-highlighting

###  Zinit plugins which need to be loaded last template end
