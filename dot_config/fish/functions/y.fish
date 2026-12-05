function y --wraps yazi --description 'Open Yazi and cd to its final directory'
    set -l tmp (mktemp -t yazi-cwd.XXXXXX); or return
    set -l cwd
    command yazi $argv --cwd-file="$tmp"
    set -l yazi_status $status
    if read --null cwd <"$tmp"; and test "$cwd" != "$PWD"; and test -d "$cwd"
        builtin cd -- "$cwd"
    end
    command rm -f -- "$tmp"
    return $yazi_status
end
