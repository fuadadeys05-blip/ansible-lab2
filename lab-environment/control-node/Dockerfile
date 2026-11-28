# Ansible control node
FROM python:3.12-slim

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && \
    apt-get install -y --no-install-recommends openssh-client sshpass git vim rsync curl && \
    rm -rf /var/lib/apt/lists/* && \
    pip install --no-cache-dir ansible

WORKDIR /ansible/lab2
CMD ["sleep", "infinity"]
