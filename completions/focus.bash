# focus CLI completion for bash
_focus_completion() {
    local cur prev opts
    COMPREPLY=()
    cur="${COMP_WORDS[COMP_CWORD]}"
    prev="${COMP_WORDS[COMP_CWORD-1]}"
    
    # Main commands
    local commands="start log status history stats export config"
    
    # Config subcommands
    local config_commands="show set"
    
    # Config keys
    local config_keys="session_minutes break_minutes sound_enabled default_tags"
    
    # Options
    local options="-t --tags -m --minutes -d --days --date --format -h --help"
    
    if [ $COMP_CWORD -eq 1 ]; then
        # First argument - complete commands
        COMPREPLY=( $(compgen -W "${commands}" -- ${cur}) )
        return 0
    fi
    
    # Complete based on command
    case "${COMP_WORDS[1]}" in
        config)
            if [ $COMP_CWORD -eq 2 ]; then
                COMPREPLY=( $(compgen -W "${config_commands}" -- ${cur}) )
            elif [ $COMP_CWORD -eq 3 ] && [ "${COMP_WORDS[2]}" = "set" ]; then
                COMPREPLY=( $(compgen -W "${config_keys}" -- ${cur}) )
            fi
            ;;
        start|log)
            if [[ ${prev} == -t ]] || [[ ${prev} == --tags ]]; then
                # Could suggest common tags from history
                COMPREPLY=()
            elif [[ ${prev} == -m ]] || [[ ${prev} == --minutes ]]; then
                COMPREPLY=( $(compgen -W "15 25 30 45 60 90" -- ${cur}) )
            else
                COMPREPLY=( $(compgen -W "-t --tags -m --minutes" -- ${cur}) )
            fi
            ;;
        history)
            if [[ ${prev} == -d ]] || [[ ${prev} == --days ]]; then
                COMPREPLY=( $(compgen -W "7 14 30 90" -- ${cur}) )
            else
                COMPREPLY=( $(compgen -W "-d --days" -- ${cur}) )
            fi
            ;;
        export)
            if [[ ${prev} == --format ]]; then
                COMPREPLY=( $(compgen -W "markdown text" -- ${cur}) )
            else
                COMPREPLY=( $(compgen -W "--date --format" -- ${cur}) )
            fi
            ;;
        *)
            COMPREPLY=( $(compgen -W "${options}" -- ${cur}) )
            ;;
    esac
}

complete -F _focus_completion focus
