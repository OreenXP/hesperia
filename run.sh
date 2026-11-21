#!/usr/bin/env bash
# Run Hesperia directly from the repository (hot reload enabled).
set -euo pipefail

src="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
exec qs -p "$src" "$@"
