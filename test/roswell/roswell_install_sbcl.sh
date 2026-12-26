#!/bin/bash

set -e

# Optional: Import test library bundled with the devcontainer CLI
source dev-container-features-test-lib

# Feature-specific tests
# The 'check' command comes from the dev-container-features-test-lib.
check "sbcl-bin remains the default" bash -c '[[ $(ros config show default.lisp) == sbcl-bin ]]'
check "source SBCL matches its configured version" bash -c '
    version=$(ros config show sbcl.version) || exit 1
    [[ $version =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || exit 1
    actual=$(ros -L sbcl run -- --version) || exit 1
    [[ $actual == "SBCL $version" || $actual == "SBCL $version".* ]]
'

# Report results
# If any of the checks above exited with a non-zero exit code, the test will fail.
reportResults
