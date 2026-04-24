#ifndef SHMEMU_H
#define SHMEMU_H

#include <sys/types.h>
#include <sys/stat.h>
#include <fcntl.h>

#ifdef __cplusplus
extern "C" {
#endif

int shm_open(const char *name, int oflag, mode_t mode);

int shm_unlink(const char *name);

#ifdef __cplusplus
}
#endif

#endif 
