#include "shmemu.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <errno.h>
#include <limits.h>

static const char *get_shm_base_dir() {
  const char *dir = getenv("TMPDIR");
  if (!dir){
    printf("\n [Warning]: TMPDIR env var not set, if you're not on termux you should not be using this library");
    dir = "/data/data/com.termux/files/usr/tmp";
  }
  return dir;
}

static void get_shm_full_path(char *dest, size_t dest_len, const char *name) {
  const char *dir = get_shm_base_dir();
  if (name[0] == '/') {
    name++;
  }
  snprintf(dest, dest_len, "%s/shm_%s", dir, name);
}

int shm_open(const char *name, int oflag, mode_t mode) {
  char full_path[PATH_MAX];
  get_shm_full_path(full_path, sizeof(full_path), name);
  return open(full_path, oflag, mode);
}

int shm_unlink(const char *name) {
  char full_path[PATH_MAX];
  get_shm_full_path(full_path, sizeof(full_path), name);
  if (unlink(full_path) == -1) {
    if (errno == ENOENT) {
      return 0;
    }
    return -1;
  }
  return 0;
}
