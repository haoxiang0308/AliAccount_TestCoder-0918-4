Memory Usage Information:
=========================
               total        used        free      shared  buff/cache   available
Mem:           534Mi       285Mi        43Mi        36Ki       215Mi       248Mi
Swap:             0B          0B          0B

Detailed Memory Information:
----------------------------
MemTotal:         546884 kB
MemFree:           44496 kB
MemAvailable:     254196 kB
Buffers:            1164 kB
Cached:           197136 kB
SwapCached:            0 kB
Active:           265156 kB
Inactive:         184396 kB
Active(anon):     251264 kB
Inactive(anon):       16 kB
Active(file):      13892 kB
Inactive(file):   184380 kB
Unevictable:           0 kB
Mlocked:               0 kB
SwapTotal:             0 kB
SwapFree:              0 kB
Dirty:               916 kB
Writeback:             0 kB
AnonPages:        251260 kB
Mapped:            81056 kB
Shmem:                36 kB
Slab:              33904 kB
SReclaimable:      23024 kB
SUnreclaim:        10880 kB
KernelStack:        1440 kB
PageTables:         1408 kB
NFS_Unstable:          0 kB
Bounce:                0 kB
WritebackTmp:          0 kB
CommitLimit:      273440 kB
Committed_AS:     467552 kB
VmallocTotal:   34359738367 kB
VmallocUsed:           0 kB
VmallocChunk:          0 kB
Percpu:              400 kB
AnonHugePages:         0 kB
ShmemHugePages:        0 kB
ShmemPmdMapped:        0 kB
HugePages_Total:       0
HugePages_Free:        0
HugePages_Rsvd:        0
HugePages_Surp:        0
Hugepagesize:       2048 kB
Hugetlb:               0 kB
DirectMap4k:       10240 kB
DirectMap2M:      948224 kB
DirectMap1G:           0 kB

Top 5 processes by memory usage:
--------------------------------
USER       PID %CPU %MEM    VSZ   RSS TTY      STAT START   TIME COMMAND
root         3 16.2 58.0 823552 317684 pts/0   Sl+  15:13   0:05 python openhands/action_execution_server.py --no-enable-browser --working-dir /workspace 35123
root       228  0.0  0.7   8532  4344 pts/2    R+   15:14   0:00 ps aux --sort=-%mem
root        28  0.2  0.7   6216  3996 ?        Ss   15:13   0:00 /usr/bin/tmux new-session -P -F#{session_id} -sopenhands-qwencoder-1e15f9c4-26a7-4454-aae7-46809c67a649 -d -c /workspace -x 1000 -y 1000
root        37  0.0  0.6   4612  3704 pts/2    Ss   15:13   0:00 /bin/bash
root         1  0.0  0.6   6016  3684 ?        Ss+  15:13   0:00 sudo python openhands/action_execution_server.py --no-enable-browser --working-dir /workspace 35123
