FROM public.ecr.aws/docker/library/python:3.13-slim-bookworm

WORKDIR /work

COPY day03.asm /work/day03.asm

RUN apt-get update && \
    apt-get install -y --no-install-recommends nasm binutils && \
    nasm -f elf64 day03.asm && \
    ld day03.o

ENTRYPOINT ["/work/a.out"]