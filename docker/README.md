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


## Test

Tests uses [goss](https://github.com/aelsabbahy/goss). It needs to be installed first.

**_Note_**: No need to build image prior to running tests

```
cd test && ./runTests.sh
```
