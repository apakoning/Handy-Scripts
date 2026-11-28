# Networking simulators

## GNS3 on RHEL 9

The maintained installer lives in [apakoning/gns3-rhel](https://github.com/apakoning/gns3-rhel).

It discovers executable locations, installs GNS3 and its dependencies, builds missing emulator helpers, configures QEMU/KVM and VNC support, and sets up live Wireshark capture. Installation and networking/capture were tested on a fresh RHEL 9.9 Workstation VM; see the standalone README for the validation scope.

Clone it as a separate repository alongside Handy-Scripts:

```bash
cd /path/to/your/GitHub
git clone https://github.com/apakoning/gns3-rhel.git
```

This directory is a catalogue reference. Keep installer code, issues, tests and releases in the standalone repository so copies do not diverge. If you previously placed a local copy here, preserve any local changes before moving it outside Handy-Scripts.
