import 'common.just'

set working-directory := '..'

[arg('OVERWRITE', long='no-preserve-auth-schema', value='--force')]
[confirm("This operation will probably mess up some important data\ncontinue? [Y/n]")]
auth-schema OVERWRITE='':
    better-auth-rs generate \
        --database postgres --generate-id uuid \
        --plugins jwt,username,anonymous,admin \
        --rate-limit-database \
        --schema-config misc/better-auth-schema-config.json \
        --output misc/auth_schema.rs {{ OVERWRITE }}
