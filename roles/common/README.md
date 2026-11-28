# Role: common

Basic Linux configuration applied to every server.

| Task | Details |
|---|---|
| Install common packages | `curl`, `vim`, `git`, `wget` (only on Debian/Ubuntu - conditional) |
| Users and groups | Creates the `developers` group and the `devops` user |
| Directories | Creates `/opt/devops` and `/opt/application/{config,logs,backup}` with owner `devops` and specific permissions (loop) |
| Server info file | `/opt/devops/server-info.txt` (mode `0640`) |

Variables (`defaults/main.yml`): `common_packages`, `common_user`, `common_group`, `common_directories`.

Tags: `install`, `users`, `directory`.
