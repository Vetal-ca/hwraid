# ghcr.io/vetal-ca/megacli

MegaCli 8.07.14 and `megaclisas-status` in one image, for LSI/Broadcom MegaRAID
controllers (tested target: MegaRAID SAS 9272-8i). Replaces the removed Docker Hub
images `rowanr/megacli` and `rowanr/megaclisas-status`.

```shell
docker build -f docker/Dockerfile -t ghcr.io/vetal-ca/megacli:8.07.14 .

docker run --rm --privileged ghcr.io/vetal-ca/megacli:8.07.14                       # status summary
docker run --rm --privileged ghcr.io/vetal-ca/megacli:8.07.14 megacli -PDList -aALL -NoLog
```

`--privileged` gives the container the controller's ioctl device
(`/dev/megaraid_sas_ioctl_node`). MegaCli comes from the
[hwraid.le-vert.net](https://hwraid.le-vert.net/) Debian repository.

Published by `.github/workflows/docker-megacli.yml` on pushes that touch the image.
