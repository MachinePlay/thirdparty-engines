# The `machineplay` account's credentials, kept apart from your own. Under
# machineplay's direnv the local stack's win.
export MACHINEPLAY_CONFIG_DIR := env("MACHINEPLAY_CONFIG_DIR", justfile_directory() / "creds")
export DOCKER_CONFIG := justfile_directory() / "creds/docker"

# Save a token of the `machineplay` account (`python -m app.service_account machineplay` in the backend mints one).
login:
    machineplay login

# Build, smoke-test, push and register an engine version on machineplay.org,
# e.g. `just upload laser 1.7 2019-02-07`, or `just upload stockfish/8 8 2016-11-01`
# for an older version kept in a subfolder. Under machineplay's direnv it
# targets the local stack.
upload path version released:
    cd {{path}} && printf '%s\n%s\n' {{replace_regex(path, '/.*', '')}} {{version}} | machineplay upload --released {{released}}
