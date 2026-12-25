#include <stdint.h>
#include <stddef.h>

#ifdef __APPLE__
#include <libproc.h>
#include <sys/proc_info.h>
#include <unistd.h>

/* Writes the name of the process whose standard input is the other end of our standard output.
   Shells put a whole pipeline in one process group, so only that group is searched.
   Returns the name's length, or 0 if there is no such process. */
uint64_t ccgrep_stdout_reader(uint8_t *name, size_t size) {
    struct pipe_fdinfo ours, theirs;
    if (proc_pidfdinfo(getpid(), STDOUT_FILENO, PROC_PIDFDPIPEINFO, &ours, sizeof ours) != sizeof ours) return 0;
    pid_t pids[1024];
    int bytes = proc_listpids(PROC_PGRP_ONLY, (uint32_t)getpgrp(), pids, sizeof pids);
    for (int i = 0; i < bytes / (int)sizeof(pid_t); i++) {
        if (proc_pidfdinfo(pids[i], STDIN_FILENO, PROC_PIDFDPIPEINFO, &theirs, sizeof theirs) != sizeof theirs) continue;
        if (theirs.pipeinfo.pipe_handle != ours.pipeinfo.pipe_peerhandle) continue;
        int len = proc_name(pids[i], name, (uint32_t)size);
        return len > 0 ? (uint64_t)len : 0;
    }
    return 0;
}
#else
uint64_t ccgrep_stdout_reader(uint8_t *name, size_t size) {
    (void)name;
    (void)size;
    return 0;
}
#endif
