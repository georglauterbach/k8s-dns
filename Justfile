# Just (https://github.com/casey/just)

set shell          := [ "/bin/sh", "-e", "-u", "-c" ]
set dotenv-load    := false

IMAGE_NAME         := "k8s-dns"
IMAGE_TAG          := `git describe --exact-match --tags 2>/dev/null || echo 'edge'`
VCS_REVISION       := `git rev-parse HEAD`

# Build the container image
@build:
    podman build --tag {{IMAGE_NAME}}:{{IMAGE_TAG}} --build-arg VCS_REVISION={{VCS_REVISION}} --build-arg VCS_VERSION={{IMAGE_TAG}} .

# Run the container image
[positional-arguments]
@run *arguments: build
    podman run --rm --tty --interactive -p 8053:8053/udp -p 8053:8053/tcp -v {{justfile_directory()}}/configuration/:/etc/bind/ {{IMAGE_NAME}}:{{IMAGE_TAG}} {{arguments}}
