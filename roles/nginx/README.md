# Role: nginx

Installs and configures the Nginx web server.

| Task | Details |
|---|---|
| Install Nginx | `apt` module |
| Nginx site configuration | Jinja2 template `templates/nginx-site.conf.j2` -> `/etc/nginx/sites-available/default`, notifies the `Reload Nginx` handler |
| Customized HTML page | Jinja2 template `templates/index.html.j2` - each server shows its own name, IP, role and environment |
| Validate + start | `block` runs `nginx -t` and starts/enables Nginx, `rescue` reports a failure, `always` prints the status |

Variables (`defaults/main.yml`): `nginx_package_name`, `nginx_document_root`, `nginx_service_name`, `nginx_port`, `nginx_server_name`, `nginx_app_name`.

Handlers: `Reload Nginx`, `Restart Nginx`.

Tags: `install`, `directory`, `config`, `deploy`, `service`.
