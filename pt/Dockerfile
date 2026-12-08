# Bancada do Swift One: Swift 6.4 e o GTK 4 da parte de interface.
#   docker build -t swift-one .
#   docker run --rm -it -p 8085:8085 -v "${PWD}:/projeto" swift-one bash
# Não instale o pacote clang aqui: ele substitui o clang do Swift.
FROM swift:6.4
RUN apt-get update \
 && DEBIAN_FRONTEND=noninteractive apt-get install -y \
    --no-install-recommends libgtk-4-dev libgtk-4-bin fonts-noto-core \
 && rm -rf /var/lib/apt/lists/*
EXPOSE 8085
WORKDIR /projeto
