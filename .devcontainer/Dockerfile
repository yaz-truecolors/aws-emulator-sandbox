# syntax=docker/dockerfile:1
FROM ubuntu:26.04
RUN apt-get update && apt-get install -y \
  sudo \
  yq \
  ripgrep \
  fd-find

ARG USERNAME=ubuntu
RUN groupadd ${USERNAME} \
  && useradd -m ${USERNAME} -g ${USERNAME} --shell /bin/bash \
  && echo "${USERNAME} ALL=(root) NOPASSWD:ALL" > /etc/sudoers.d/${USERNAME} \
  && chmod 755 /etc/sudoers.d/${USERNAME}

WORKDIR /home/${USERNAME}
USER ${USERNAME}
