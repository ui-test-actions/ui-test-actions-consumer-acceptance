#!/usr/bin/env bash
set -euo pipefail
if [[ "$RUNNER_OS" == Linux ]]; then
  # Retry after refreshing the image's package index, which goes stale when Ubuntu supersedes a package
  # (ui-test-actions#122; the action itself already does this).
  apt=(sudo apt-get -o DPkg::Lock::Timeout=40 -o Acquire::Retries=2)
  packages=(python3-tk xvfb xauth xdotool xclip openbox wmctrl python3-pyatspi at-spi2-core dbus-x11)
  if ! "${apt[@]}" install -y --no-install-recommends "${packages[@]}"; then
    "${apt[@]}" update
    "${apt[@]}" install -y --no-install-recommends "${packages[@]}"
  fi
fi
