FROM --platform=linux/amd64 ubuntu

# ---------- BASE ----------


RUN apt-get update && \  
    apt-get install -y sudo curl ca-certificates lilypond

ENV HOME=/var/lilypond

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

