FROM alpine:3.16 

RUN apk update && \
    apk add git gcc musl-dev

RUN git clone "https://gitlab.sorbonne-paris-nord.fr/franck.butelle/couleurs.git"

WORKDIR /couleurs
RUN gcc -o couleurs main.c couleurs.c

ENTRYPOINT ["./couleurs"]
