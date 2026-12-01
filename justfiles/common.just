set unstable
set lists

# Since it is supposed to only fail when we are in the dev env, we won't ever use the windows equivalent
[windows]
@_require-host:

[unix]
@_require-host:
    [ "${DOCKERIZED:-0}" != 1 ] || { printf 'You cannot do this action while being in the dev env.\n' >&2; exit 1; }
