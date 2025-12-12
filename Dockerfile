FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    openssh-server \
    sudo \
    vim \
    nano \
    mc \
    curl \
    git \
    cron \
    tzdata \
    && rm -rf /var/lib/apt/lists/*

RUN mkdir -p /var/run/sshd

ARG USERNAME=student
ARG UID=1000
ARG GID=1000

RUN groupadd -g ${GID} ${USERNAME} \
    && useradd -m -u ${UID} -g ${GID} -s /bin/bash ${USERNAME} \
    && echo "${USERNAME}:student" | chpasswd \
    && echo "${USERNAME} ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/${USERNAME} \
    && chmod 0440 /etc/sudoers.d/${USERNAME}

# SSH config
COPY sshd_config /etc/ssh/sshd_config

EXPOSE 22

CMD ["/bin/bash", "-lc", "ssh-keygen -A && exec /usr/sbin/sshd -D -e"]
