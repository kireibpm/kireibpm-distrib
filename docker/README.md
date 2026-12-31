KireiBPM docker images
=========================

## Build SNAPSHOT version

```
./build.sh --
```

## Build TAG version

```
docker build -t kireibpm/kirei:<VERSION> .
```

**Note**: The Dockerfile uses a multi-arch Java base image (`amazoncorretto:17-alpine`) so builds work on both `linux/amd64` and `linux/arm64/v8` (e.g. Apple Silicon). Docker will automatically pull the right variant for your platform.

To inspect the supported platforms for the base image:

```
docker buildx imagetools inspect amazoncorretto:17-alpine
```

## Local alpha example with PostgreSQL

The [Compose example](compose.yaml) runs the published `2024.2a` alpha image
with PostgreSQL. The image is **Linux ARM64 only**. This example is for local
testing, not production: PostgreSQL 12 is end-of-life and the image has default
monitoring credentials. The application is bound to `127.0.0.1:8080`; PostgreSQL
is not exposed on the host. For deployment instructions, refer to DocSpace.

From the repository's `docker` directory, set the following environment
variables to distinct, strong **alphanumeric** passwords before running Compose.
The current image substitutes passwords into configuration files using `sed`,
so punctuation may not work correctly:

```sh
export POSTGRES_PASSWORD='<postgres-password>'
export DB_PASS='<runtime-database-password>'
export BIZ_DB_PASS='<business-database-password>'
export RUNTIME_ADMIN_PASSWORD='<runtime-admin-password>'
export PLATFORM_PASSWORD='<platform-admin-password>'

docker compose -f compose.yaml up -d
docker compose -f compose.yaml logs -f kireibpm
```

PostgreSQL creates the two databases and users on the first start of the named
volume. Changing the environment variables later does not update existing
database users; keep the original passwords for the lifetime of the volume.
The image configures runtime credentials on its first container start.
The technical runtime administrator is `install`; the platform administrator
is `platformAdmin`. These are not necessarily application login accounts.
The HTTP management API is disabled by default.

## Test

Tests uses [goss](https://github.com/aelsabbahy/goss). It needs to be installed first.

**_Note_**: No need to build image prior to running tests

```
cd test && ./runTests.sh
```
