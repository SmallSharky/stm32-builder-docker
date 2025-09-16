ARG BASE_IMAGE=ubuntu:24.04

FROM ${BASE_IMAGE} as base

LABEL maintainer="SmallSharky <kizzyol76@gmail.com>"
LABEL description="Builder image with all necessary tools and libraries for building STM32CubeIDE projects"
LABEL version="1.0.0"

# Install dependencies
RUN apt-get -y update \
    && apt-get install -y \
    gcc \
    g++ \
    x11-apps \
    libswt-gtk-4-java \
    bash  \
    build-essential \
    cmake \
    ninja-build \
    git \
    wget \
    unzip \
    zenity \
    libssl-dev \
    libboost-all-dev \
    libprotobuf-dev \
    protobuf-compiler \
    libgflags-dev \
    libsnappy-dev \
    zlib1g-dev \
    libbz2-dev \
    liblz4-dev \
    libzstd-dev \
    libhiredis-dev \
    libmysqlclient-dev \
    libpq-dev \
    libcurl4-openssl-dev \
    libgtest-dev \
    python3 \
    python3-pip \
    python3-dotenv \
    python3-requests \
    python3-paramiko \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

ENV STM32CUBEIDE_VERSION=1.19.0
ENV DEBIAN_FRONTEND=noninteractive
ENV LICENSE_ALREADY_ACCEPTED=1
ENV TZ=Etc/UTC
ENV PATH="${PATH}:/opt/st/stm32cubeide_${STM32CUBEIDE_VERSION}"
# ENV DISPLAY=:0

COPY st-stm32cubeide_1.19.0_25607_20250703_0907_amd64.sh.zip /tmp/stm32cubeide-installer.sh.zip
# Unzip STM32 Cube IDE and delete zip file
RUN unzip -p /tmp/stm32cubeide-installer.sh.zip > /tmp/stm32cubeide-installer.sh && rm /tmp/stm32cubeide-installer.sh.zip

# Install STM32 Cube IDE and delete installer
RUN chmod +x /tmp/stm32cubeide-installer.sh \
    && printf "\nn\n"| /tmp/stm32cubeide-installer.sh --nox11 \
    && rm /tmp/stm32cubeide-installer.sh

# "\n" - press "Enter" to confirm the default installation path
# "n\n" - press "n" to not install JLink udev rules
