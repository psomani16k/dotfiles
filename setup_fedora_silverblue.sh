#!/bin/bash

# Run this on the host, not inside a toolbox

# Installing dms
echo -e "\033[1;32m|=== INSTALLING DANK MATERIAL SHELL ===|\033[0m"
fedora_version=$(rpm -E %fedora)
# This repo file also includes the avengemedia/danklinux dependency repo
sudo curl -fsSL -o /etc/yum.repos.d/_copr:copr.fedorainfracloud.org:avengemedia:dms.repo \
  "https://copr.fedorainfracloud.org/coprs/avengemedia/dms/repo/fedora-${fedora_version}/avengemedia-dms-fedora-${fedora_version}.repo"
rpm-ostree refresh-md
rpm-ostree install --idempotent dms
