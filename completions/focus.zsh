# focus CLI completion for zsh
#compdef focus

_focus() {
    local curcontext="$curcontext" state line
    typeset -A opt_args

    local -a commands
    commands=(
        'start:Start a focus session with timer'
        'log:Quickly log a completed session'
        'status:Show today'\''s focus status'
        'history:Show session history'
        'stats:Show overall statistics'
        'export:Export sessions as daily log'
        'config:Manage configuration'
    )

    _arguments -C \
        '(-h --help)'{-h,--help}'[Show help message]' \
        '(--version)--version[Show version]' \
        '1: :->command' \
        '*:: :->args'

    case "$state" in
        command)
            _describe -t commands 'focus commands' commands
            ;;
        args)
            case "$line[1]" in
                start|log)
                    _arguments \
                        '(-t --tags)'{-t,--tags}'[Tags for categorization]:tags:' \
                        '(-m --minutes)'{-m,--minutes}'[Session duration in minutes]:minutes:(15 25 30 45 60 90)' \
                        '*:description:'
                    ;;
                history)
                    _arguments \
                        '(-d --days)'{-d,--days}'[Number of days to show]:days:(7 14 30 90)'
                    ;;
                export)
                    _arguments \
                        '--date[Date to export (YYYY-MM-DD)]:date:' \
                        '--format[Export format]:format:(markdown text)'
                    ;;
                config)
                    local -a config_cmds
                    config_cmds=(
                        'show:Show current configuration'
                        'set:Set a configuration value'
                    )
                    _arguments \
                        '1: :->config_cmd' \
                        '2: :->config_key' \
                        '3: :->config_value'
                    
                    case "$state" in
                        config_cmd)
                            _describe -t config_cmds 'config commands' config_cmds
                            ;;
                        config_key)
                            local -a keys
                            keys=(session_minutes break_minutes sound_enabled default_tags)
                            _describe -t keys 'config keys' keys
                            ;;
                    esac
                    ;;
            esac
            ;;
    esac
}

_focus "$@"
