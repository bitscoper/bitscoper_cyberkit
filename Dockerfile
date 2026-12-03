# By Abdullah As-Sadeed

FROM archlinux:latest

LABEL org.opencontainers.image.base.name="docker.io/library/archlinux:latest"
LABEL org.opencontainers.image.title="Bitscoper CyberKit"
LABEL org.opencontainers.image.ref.name="bitscoper_cyberkit"
LABEL org.opencontainers.image.description="A Flutter application offering Bluetooth Low Energy Scanner, IPv4 Subnet Scanner, mDNS Scanner, UPnP Scanner, Route Tracer, TCP Port Scanner, Pinger, DNS Record Retriever, File Hash Calculator, String Hash Calculator, Base Encoder, Series URI Crawler, OGP Data Extractor, WHOIS Retriever, CVSS Calculator, Morse Code Translator, and Wi-Fi Details Viewer"
LABEL org.opencontainers.image.authors="Abdullah As-Sadeed"
LABEL org.opencontainers.image.vendor="bitscoper"
LABEL org.opencontainers.image.licenses="GPL-3.0-only"
LABEL org.opencontainers.image.source="https://github.com/bitscoper/bitscoper_cyberkit/"
LABEL org.opencontainers.image.documentation="https://github.com/bitscoper/bitscoper_cyberkit/"
LABEL org.opencontainers.image.url="https://github.com/bitscoper/bitscoper_cyberkit/"
LABEL org.opencontainers.image.version="2026.10.2+2026102"

RUN pacman -Syu --noconfirm gtk3 unzip wget

RUN wget https://github.com/bitscoper/bitscoper_cyberkit/releases/latest/download/Linux_x64_Executable.zip -O /tmp/Linux_x64_Executable.zip

RUN mkdir -p /opt/Linux_x64_Executable/

RUN unzip /tmp/Linux_x64_Executable.zip -d /opt/Linux_x64_Executable/

WORKDIR /opt/Linux_x64_Executable/

RUN chmod +x ./Bitscoper_CyberKit

CMD ["./Bitscoper_CyberKit"]
