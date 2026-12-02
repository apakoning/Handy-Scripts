#!/bin/bash
# Purpose: Looks for selected signature-related messages in enabled DNF repositories. Runs sudo dnf makecache and updates local repository metadata.
for r in $(grep -RhoP '^\[\K[^]]+' /etc/yum.repos.d/*.repo | sort -u); do
  if dnf repolist --enabled 2>/dev/null | awk '{print $1}' | grep -qx "$r"; then
    echo "=== $r ==="
    sudo dnf -v makecache --disablerepo="*" --enablerepo="$r" 2>&1 | egrep -i 'signature not supported|sha1|repo:' | head -30
  fi
done

