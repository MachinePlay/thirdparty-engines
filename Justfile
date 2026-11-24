# Build, smoke-test, push and register an engine on machineplay.org, e.g.
# `just upload laser 1.7`. Under machineplay's direnv it targets the local stack.
upload engine version:
    cd {{engine}} && printf '%s\n%s\n' {{engine}} {{version}} | machineplay upload
