# syntax=docker/dockerfile:1
FROM ubuntu:26.04
RUN apt-get update && apt-get install -y \
  sudo \
  yq \
  ripgrep \
  fd-find

ARG USERNAME=ubuntu
RUN if id ubuntu >/dev/null 2>&1 && [ "${USERNAME}" != "ubuntu" ]; then userdel -r ubuntu; fi \
  && if ! id ${USERNAME} >/dev/null 2>&1; then \
    groupadd -g 1000 ${USERNAME} \
    && useradd -m ${USERNAME} -u 1000 -g ${USERNAME} --shell /bin/bash; \
  fi \
  && echo "${USERNAME} ALL=(root) NOPASSWD:ALL" > /etc/sudoers.d/${USERNAME} \
  && chmod 755 /etc/sudoers.d/${USERNAME}

WORKDIR /home/${USERNAME}
USER ${USERNAME}
