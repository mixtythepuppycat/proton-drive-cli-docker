# proton-drive-cli-docker
Docker container for proton-drive-cli.

## How to use with Unraid

### Setup

Setup your auth into proton drive with the following

```
mkdir -p /mnt/user/appdata/proton-drive-cli

docker run --rm -it \
  -v /mnt/user/appdata/proton-drive-cli:/data \
   ghcr.io/mixtythepuppycat/proton-drive-cli:0.9.0 auth login
```

Then to run any backups

```
docker run --rm \
  -v /mnt/user/appdata/proton-drive-cli:/data \
  -v /mnt/user/your-share:/backups:ro \
  ghcr.io/mixtythepuppycat/proton-drive-cli:0.9.0 filesystem upload /backups/* /my-files/Backups
```