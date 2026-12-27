#!/bin/sh
# Verifies the last commit on this Mac, and records the result on GitHub as the commit's `verify-macos`
# status. The rule on main requires that status, as well as CI's own `verify` on Linux.
set -eu
cd "$(dirname "$0")"

fail() {
    echo "signoff: $1" >&2
    exit 1
}

[ "$(uname)" = Darwin ] || fail "only a Mac can sign off"

commit=$(git rev-parse HEAD)
gh api --silent "repos/{owner}/{repo}/commits/$commit" || fail "can't find $commit on GitHub: push it first"

record() { # STATE DESCRIPTION
    gh api --silent "repos/{owner}/{repo}/statuses/$commit" \
        -f context=verify-macos -f state="$1" -f description="$2"
    echo "signoff: $commit: $2"
}

# A clean checkout, so that nothing uncommitted or left over from an earlier build affects the result.
checkout=$(mktemp -d)
trap 'git worktree remove --force "$checkout"' EXIT
trap 'exit 130' INT TERM
git worktree add --quiet --detach "$checkout" "$commit"

(cd "$checkout" && blood pkg fetch) || fail "can't fetch dependencies"

if (cd "$checkout" && just verify); then
    record success "Passed on a Mac"
else
    record failure "Failed on a Mac"
    exit 1
fi
