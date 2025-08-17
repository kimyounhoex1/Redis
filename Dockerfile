# Ubuntu 기반 C/C++ 개발환경
FROM ubuntu:22.04

# 기본 패키지 업데이트 & C/C++ 컴파일러, GDB 설치
RUN apt-get update && apt-get install -y \
    build-essential \
    gdb \
    clang \
    cmake \
    make \
    git \
    vim \
    && rm -rf /var/lib/apt/lists/*

# 유저 생성 (root 말고 dev 유저로 작업 추천)
RUN useradd -ms /bin/bash dev
USER dev
WORKDIR /workspace