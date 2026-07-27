FROM debian:13-slim

RUN apt-get update \
 && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
      build-essential gdb gdbserver nasm make binutils libc6-dbg \
      strace file procps git ca-certificates python3 \
 && rm -rf /var/lib/apt/lists/*

WORKDIR /workspace
CMD ["bash"]
