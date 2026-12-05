FROM --platform=linux/amd64 ubuntu

RUN apt-get update && \  
    apt-get install -y \
    sudo \
    curl \
    ca-certificates \
    lilypond \
    python3 \
    python3-venv \
    python3-pip \
    && \
    rm -rf /var/lib/apt/lists/*

ENV HOME=/var/lilypond
ENV VENV_PATH=/var/lilypond/.venv
ENV PATH="${VENV_PATH}/bin:${PATH}:/tools"

RUN groupadd -g 501 lily    
RUN useradd -m \
    -d $HOME \
    -s /usr/bin/bash \
    -g lily \
    -G sudo \
    -u 501 \
    lily

RUN echo "root:password" | chpasswd
RUN echo "lily:password" | chpasswd

USER lily:sudo

WORKDIR $HOME 

RUN python3 -m venv "$VENV_PATH" && \
    "$VENV_PATH/bin/pip" install --no-cache-dir --upgrade pip && \
    "$VENV_PATH/bin/pip" install --no-cache-dir python-ly && \
    echo "source \"$VENV_PATH/bin/activate\"" >> "$HOME/.bashrc"