#!/usr/bin/env bash
# Purpose: Older shortcut that forwards to the DNF repository signature diagnostic, which may update repository caches.
# Compatibility entry point for the renamed repository diagnostic.
exec bash "$(dirname -- "${BASH_SOURCE[0]}")/check-dnf-repo-signatures.sh" "$@"
