# Tiny demo image. Nothing runs; this exists only to be signed and attested.
FROM alpine:3.20
LABEL org.opencontainers.image.title="keyless-signing-demo"
RUN echo "built in github actions, signed keyless with a fulcio identity" > /note.txt
