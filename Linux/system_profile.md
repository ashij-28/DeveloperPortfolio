# System Profile

**Name:** Aashi Jain | **Roll No:** 2601420011
**Date:** Fri Dec 4 2026
**Environment:** Coddy Tech browser terminal (Linux sandbox)

| Item | Value |
|------|-------|
| OS | Alpine Linux v3.21 |
| Kernel | 6.18.60 |
| Architecture | x86_64 |
| Hostname | localhost |
| User | user (shown in the terminal prompt) |
| CPU | AMD EPYC 7B13 |
| CPU cores | 6 |
| Total RAM | 3.8 GiB |
| RAM used | 319.5 MiB |
| RAM free | 3.3 GiB |
| Swap | 0 |
| Root filesystem size | 512 MiB (2.8 MiB used, 510 MiB available, 1%) |
| Storage type | Unknown (lsblk is not available in this sandbox) |
| Uptime | 1 day, 1:38 |
| Load average | 0.14, 0.20, 0.17 |

## Commands used

- `grep PRETTY_NAME /etc/os-release` for the OS name
- `uname -r` and `uname -m` for kernel and architecture
- `hostname` and `whoami` for host and user
- `awk -F: '/model name/' /proc/cpuinfo` for the CPU model
- `grep -c '^processor' /proc/cpuinfo` for the core count
- `free -h` for memory
- `df -h /` for disk usage
- `uptime` for uptime and load
