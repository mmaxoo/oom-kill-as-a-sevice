# A Spectacularly Unoptimized Process Killer

While studying how the Linux Out-Of-Memory (OOM) killer works, I thought: "Why send a simple kill -9 when I can weaponize cgroups and cause a massive RAM spike?" 

This mini project (really small to be considered an actual project) is a fun, educational, and spectacularly unoptimized way to assassinate a process. Instead of just killing it, I trap the target in a cgroup and blow it up using a memory stressor. 

## Demo

![Operation Demo](operation.gif)

## The Concept

The goal wasn't efficiency; it was to play with RAM spikes and cgroup v2. 

Normally, the Linux OOM killer tries to pick the "best" process to kill to free up memory. But by using the `memory.oom.group` flag, we can tell the kernel: *"If this cgroup runs out of memory, don't think. Just kill **everyone** inside it."*

## How It Works

1. **The Trap:** The script creates a temporary `cgroup v2` and sets a strict memory limit of **8MB**, completely disabling swap.
2. **The Rule:** It sets `memory.oom.group = 1`. This is the magic switch that turns the cgroup into a single sacrificial entity.
3. **The Hostage:** It moves your target PID into this cgroup.
4. **The Bomb:** It compiles and runs `stress.c`, a tiny program that attempts to allocate a massive **16GB** of RAM.
5. **The Detonation:** The stressor is moved into the same cgroup. It instantly breaches the 8MB limit. The kernel triggers an OOM event, reads the `oom.group` flag, and wipes out the entire cgroup—taking your target down with it in a spectacular display of collateral damage.

## Usage

**1. Clone the repo:**
```bash
git clone https://github.com/mmaxoo/oom-kill-as-a-sevice
cd oom-kill-as-a-service
