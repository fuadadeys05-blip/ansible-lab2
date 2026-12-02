# Ansible Lab 2 - Complete Ansible Automation (Beginner to Advanced)

**Student:** Fuad
**Scenario:** Company Web Server Automation - 2 Ubuntu web servers + 1 database server, automated with Ansible and executed through the Semaphore GUI.

| Container | Role |
|---|---|
| `ansible-control` | Ansible control node |
| `managed-node-1` | Web Server 1 |
| `managed-node-2` | Web Server 2 |
| `managed-node-3` | Database Server |
| `ansible-semaphore` | Ansible GUI (Semaphore) |

Every part was executed on these containers. The exact commands of each part are in [`commands/`](commands), the full console output is in [`evidence/logs/`](evidence/logs) and screenshots are in [`evidence/screenshots/`](evidence/screenshots).

---

## Project structure

```
ansible-lab2/
├── ansible.cfg                 # PART 2 (+ roles_path from PART 21)
├── inventory/
│   ├── hosts.ini               # PART 1 - webservers, dbservers, production
│   ├── exercise1-hosts.ini     # Student Exercise 1 - development, testing, production
│   ├── group_vars/             # all.yml, webservers.yml, dbservers.yml
│   └── host_vars/              # managed-node-1/2/3.yml
├── playbooks/
│   ├── 01-connectivity.yml     # PART 4
│   ├── 02-facts.yml            # PART 6
│   ├── 03-users.yml            # PART 10 - users and groups
│   ├── 04-packages.yml         # PART 10 - packages
│   ├── 05-webserver.yml        # PART 9  - Jinja2 template
│   ├── 06-conditions-loops.yml # PART 7
│   ├── 07-handlers.yml         # PART 8
│   ├── 08-file-management.yml  # PART 9  - file, copy, lineinfile
│   ├── 09-services.yml         # PART 11
│   ├── 10-roles.yml            # PART 12 - roles on webservers
│   ├── 11-vault.yml            # PART 13
│   ├── 12-tags.yml             # PART 14
│   ├── 13-error-handling.yml   # PART 15
│   ├── 14-delegation.yml       # PART 16 - delegation
│   ├── 15-parallel-serial.yml  # PART 16 - forks / serial
│   ├── 16-collections.yml      # PART 17
│   ├── variables.yml           # PART 5
│   ├── exercise3-server-report.yml
│   ├── exercise4-conditions-loops.yml
│   └── site.yml                # PART 22 - capstone (all roles + vault)
├── roles/
│   ├── common/                 # packages, devops user, directories, permissions
│   ├── nginx/                  # nginx install, Jinja2 config + HTML, handlers, validation
│   └── postgresql/             # PostgreSQL install, database + user (vault credentials)
├── templates/index.html.j2     # PART 9
├── files/index.html            # PART 9
├── vars/app_vars.yml           # PART 5 - vars_files example
├── vault/secrets.yml           # PART 13 - encrypted with Ansible Vault
├── collections/requirements.yml# PART 17 / 21 - collections needed (Semaphore installs them)
├── dynamic-inventory/aws_ec2.yml # PART 18
├── Jenkinsfile                 # PART 20
├── lab-environment/            # Docker environment used for the lab (docker-compose)
├── commands/                   # exact commands executed for every part
└── evidence/                   # logs + screenshots of every part
```

> **Note on `group_vars` / `host_vars`:** Ansible loads these folders relative to the inventory file (or the playbook). Because the inventory is `inventory/hosts.ini` and the playbooks are in `playbooks/`, they are placed in `inventory/group_vars` and `inventory/host_vars` so they are loaded by ad-hoc commands, playbooks and Semaphore alike.

---

## How to run

```bash
# 1. Start the lab environment (Docker Desktop)
cd lab-environment
docker compose up -d --build

# 2. Open the control node
docker exec -it ansible-control bash
cd /ansible/lab2            # project copy (see lab-environment/run-and-log.sh)

# 3. Run the complete automation
ansible all -m ping
ansible-playbook playbooks/site.yml --ask-vault-pass
```

| Service | URL / login |
|---|---|
| Web Server 1 | http://localhost:8081 |
| Web Server 2 | http://localhost:8082 |
| Semaphore GUI | http://localhost:3000 - `admin` / `Admin@123` |
| Managed nodes SSH | `root` / `Ansible@123` (disposable lab password from Lab 1) |

The Vault password is **not** stored in this repository (`.vault_pass.txt` is in `.gitignore`).

---

## Parts completed

| Part | Topic | Files | Evidence |
|---|---|---|---|
| Setup | Lab environment (Docker) | `lab-environment/` | `part00-*` |
| 1 | Inventory + **Exercise 1** | `inventory/hosts.ini`, `inventory/exercise1-hosts.ini` | `part01-inventory` |
| 2 | ansible.cfg | `ansible.cfg` | `part02-ansible-cfg` |
| 3 | Ad-hoc commands + **Exercise 2** | `commands/part03-adhoc-commands.txt` | `part03-adhoc-commands` |
| 4 | Playbooks (verbose, syntax-check, check, diff, limit) | `playbooks/01-connectivity.yml` | `part04-playbooks` |
| 5 | Variables (vars, vars_files, group_vars, host_vars, -e, register, facts) | `playbooks/variables.yml` | `part05-variables` |
| 6 | Facts + **Exercise 3** (server report) | `playbooks/02-facts.yml`, `playbooks/exercise3-server-report.yml` | `part06-facts` |
| 7 | Conditions and loops + **Exercise 4** | `playbooks/06-conditions-loops.yml`, `playbooks/exercise4-conditions-loops.yml` | `part07-conditions-loops` |
| 8 | Handlers | `playbooks/07-handlers.yml` | `part08-handlers` |
| 9 | Files and Jinja2 templates | `playbooks/08-file-management.yml`, `playbooks/05-webserver.yml`, `templates/index.html.j2` | `part09-files-templates` |
| 10 | Users and packages | `playbooks/03-users.yml`, `playbooks/04-packages.yml` | `part10-users-packages` |
| 11 | Services | `playbooks/09-services.yml` | `part11-services` |
| 12 | Roles (`ansible-galaxy role init`) | `roles/`, `playbooks/10-roles.yml` | `part12-roles` |
| 13 | Ansible Vault (create, view, edit, decrypt, encrypt, rekey) | `vault/secrets.yml`, `playbooks/11-vault.yml` | `part13a-*`, `part13b-*` |
| 14 | Tags (`--tags`, `--skip-tags`, `--list-tags`) | `playbooks/12-tags.yml`, tags in all roles | `part14-tags` |
| 15 | Error handling (ignore_errors, failed_when, changed_when, block/rescue/always) | `playbooks/13-error-handling.yml` | `part15-error-handling` |
| 16 | Delegation, forks, serial, idempotency, check mode | `playbooks/14-delegation.yml`, `playbooks/15-parallel-serial.yml` | `part16-advanced-execution` |
| 17 | Collections and Galaxy | `playbooks/16-collections.yml`, `collections/requirements.yml` | `part17-collections` |
| 18 | Dynamic inventory (AWS EC2) | `dynamic-inventory/aws_ec2.yml` | `part18-dynamic-inventory` |
| 19 | Ansible Lint (passes the `production` profile) | whole project | `part19-ansible-lint` |
| 20 | CI/CD with Jenkins | `Jenkinsfile` | `part20-cicd-jenkins` |
| 21 | Semaphore GUI (connected to this GitHub repository) | project, key store, repository, inventory, 6 task templates | `part21-semaphore-*`, `evidence/screenshots/semaphore/` |
| 22 | **Capstone project** | `playbooks/site.yml` + 3 roles + vault | `part22-capstone`, `evidence/screenshots/website/` |

### Notes about the lab environment

* **Part 11 / 22 - systemd:** the Docker managed nodes do not run systemd as PID 1 (as the lab notes), so `systemctl status nginx` fails. Services are managed with the Ansible `service` module (SysV init scripts) and Nginx is validated with `nginx -t`.
* **Part 17:** the lab shows `ansible.posix.cron`, but the cron module is `ansible.builtin.cron` (the ansible.posix collection has no cron module). The playbook uses `ansible.builtin.cron` and demonstrates the collection with `ansible.posix.acl`.
* **Part 18:** the AWS dynamic inventory file and requirements are complete; the `--graph` command reports `Unable to locate credentials` because no AWS account is used in this lab (the lab states AWS credentials are required).
* **Part 20:** the Jenkins pipeline reads the Vault password from a Jenkins "Secret file" credential (`ansible-vault-password`), so no secret is committed to Git.

---

## Screenshots

| Folder | Content |
|---|---|
| [`evidence/screenshots/terminal/`](evidence/screenshots/terminal) | Console output of every part (one or more screens per part) |
| [`evidence/screenshots/semaphore/`](evidence/screenshots/semaphore) | Semaphore project: task history, 6 task templates, key store, repository, inventory, variable group, and the log (start + PLAY RECAP) of every template run |
| [`evidence/screenshots/website/`](evidence/screenshots/website) | The customized pages served by Web Server 1 and Web Server 2 |

---

## Capstone requirements checklist (Part 22)

| Task | Requirement | Where |
|---|---|---|
| 1 | Groups `webservers`, `dbservers`, `production` | `inventory/hosts.ini` |
| 2 | SSH configured, connectivity verified, facts gathered | `inventory/hosts.ini` (`[all:vars]`), `ansible all -m ping`, `02-facts.yml` |
| 3 | DevOps user, Git/Curl/Vim, application directories, file permissions | `roles/common` |
| 4 | Nginx on both web servers, customized HTML, Jinja2 config, start/enable, `nginx -t` validation | `roles/nginx` |
| 5 | PostgreSQL, database `appdb`, database user, credentials in Vault | `roles/postgresql`, `vault/secrets.yml` |
| 6 | Variables, loops, conditionals, handlers, tags, error handling | all three roles |
| 7 | Roles `common`, `nginx`, `postgresql` | `roles/` |
| 8 | GitHub + Semaphore + task templates + GUI execution | Semaphore project `Ansible-Production-Automation`, repository `https://github.com/fuadadeys05-blip/ansible-lab2.git` (branch `main`), tasks #8-#13 cloned from GitHub (`evidence/screenshots/semaphore/04-repository.png`, `evidence/logs/part21-semaphore-task*.txt`) |
| 9 | Validation commands | `evidence/logs/part22-capstone.txt` |
