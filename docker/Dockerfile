# MegaCli + megaclisas-status for LSI/Broadcom MegaRAID controllers.
# MegaCli comes from the hwraid.le-vert.net Debian repository (same maintainer
# as this repo); megaclisas-status from wrapper-scripts/ of this checkout.
#
#   docker build -f docker/Dockerfile -t ghcr.io/vetal-ca/megacli:<tag> .
#   docker run --rm --privileged vetalca/megacli                  # megaclisas-status
#   docker run --rm --privileged vetalca/megacli megacli -PDList -aALL -NoLog
FROM debian:trixie-slim

ARG HWRAID_REPO=https://hwraid.le-vert.net/debian
RUN set -eux; \
    apt-get update; \
    apt-get install -y --no-install-recommends ca-certificates curl gpg; \
    curl -fsSL "${HWRAID_REPO}/hwraid.le-vert.net.gpg.key" | gpg --dearmor -o /usr/share/keyrings/hwraid.gpg; \
    echo "deb [signed-by=/usr/share/keyrings/hwraid.gpg] ${HWRAID_REPO} trixie main" > /etc/apt/sources.list.d/hwraid.list; \
    apt-get update; \
    apt-get install -y --no-install-recommends megacli python3; \
    apt-get purge -y --auto-remove curl gpg; \
    rm -rf /var/lib/apt/lists/*; \
    megacli -v -NoLog | grep -i "ver" | head -1

COPY wrapper-scripts/megaclisas-status /usr/local/sbin/megaclisas-status
RUN chmod 0755 /usr/local/sbin/megaclisas-status

# MegaCli writes MegaSAS.log to the working directory unless -NoLog is given.
WORKDIR /tmp
COPY docker/entrypoint.sh /usr/local/bin/entrypoint.sh
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
CMD ["megaclisas-status"]
