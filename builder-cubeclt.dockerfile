FROM ubuntu:24.04

LABEL maintainer="SmallSharky <kizzyol76@gmail.com>"
LABEL description="Builder image with all necessary tools and libraries for building the project"
LABEL version="1.0.2"

RUN apt-get update && apt-get install -y \
    build-essential \
    cmake \
    ninja-build \
    git \
    wget \
    unzip \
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

# Install arm-none-eabi-gcc
RUN wget https://developer.arm.com/-/media/Files/downloads/gnu/14.3.rel1/binrel/arm-gnu-toolchain-14.3.rel1-x86_64-arm-none-eabi.tar.xz && \
    tar -xJf arm-gnu-toolchain-14.3.rel1-x86_64-arm-none-eabi.tar.xz && \
    mv arm-gnu-toolchain-14.3.rel1-x86_64-arm-none-eabi /opt/gcc-arm-none-eabi   && \
    ln -s /opt/gcc-arm-none-eabi/bin/arm-none-eabi-gcc /usr/local/bin/arm-none-eabi-gcc && \
    ln -s /opt/gcc-arm-none-eabi/bin/arm-none-eabi-g++ /usr/local/bin/arm-none-eabi-g++ && \
    rm arm-gnu-toolchain-14.3.rel1-x86_64-arm-none-eabi.tar.xz

ENV PATH="/opt/gcc-arm-none-eabi/bin:${PATH}"

# Install STM32CubeCLT
COPY st-stm32cubeclt_1.19.0_25876_20250729_1159_amd64.sh.zip /tmp/
RUN cd /tmp && unzip st-stm32cubeclt_1.19.0_25876_20250729_1159_amd64.sh.zip && \
    chmod +x st-stm32cubeclt_1.19.0_25876_20250729_1159_amd64.sh && \
    echo | LICENSE_ALREADY_ACCEPTED=1 ./st-stm32cubeclt_1.19.0_25876_20250729_1159_amd64.sh --nox11 && \
    rm st-stm32cubeclt_1.19.0_25876_20250729_1159_amd64.sh /tmp/st-stm32cubeclt_1.19.0_25876_20250729_1159_amd64.sh.zip
