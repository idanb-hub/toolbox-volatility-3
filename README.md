# Volatility 3

Containerized version of Volatility 3 framework for memory forensics.

Tool info: [https://volatilityfoundation.org/](https://volatilityfoundation.org/)


## Build

Use the following command to build the container:

```bash
$ docker build --tag=toolbox/volatility-3 --pull .
$ # podman build --tag=toolbox/volatility-3 --pull .
```

## Usage

```bash
$ docker run --rm -it toolbox/volatility-3
$ # podman run --rm -it toolbox/volatility-3
```
