#
# Description: Dockerized version of Volatility 3 framework for memory forensics.
#

# Use debian:bookworm-slim as the latest LTS
FROM debian:bookworm-slim

WORKDIR /opt/

# Install Volatility 3
RUN apt update \
    && apt install -y python3 python3-pip python-is-python3 git \
    && git clone https://github.com/volatilityfoundation/volatility3.git \
    && cd volatility3 \
		&& git checkout tags/v2.28.0 \
    && pip3 install -r requirements.txt --break-system-packages \
    && echo 'export PATH=/opt/volatility3:$PATH' >> ~/.bashrc \
    && apt purge -y git \
    && apt autoremove -y

# Keep running
ENTRYPOINT ["sleep", "infinity"]
