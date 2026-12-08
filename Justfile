# Build, smoke-test, push and register an engine version on machineplay.org,
# e.g. `just upload laser 1.7 2019-02-07`, or `just upload stockfish/8 8 2016-11-01`
# for an older version kept in a subfolder. Under machineplay's direnv it
# targets the local stack.
upload path version released:
    cd {{path}} && printf '%s\n%s\n' {{replace_regex(path, '/.*', '')}} {{version}} | machineplay upload --released {{released}}
