if status is-interactive
    set -g fish_greeting

    function ls
        command ls --color=never $argv
    end

    fish_add_path /sbin /usr/sbin
end
