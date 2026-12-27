#! /bin/sh

# Starts the given image and checks that `named` runs with the default
# configuration and that the hook in the user script is called

set -e -u

readonly IMAGE="${1:?usage: test_image.sh <IMAGE>}"

WORKDIR=$(mktemp -d)
CONTAINER=''

cleanup() {
  [ -z "${CONTAINER}" ] || docker rm --force "${CONTAINER}" >/dev/null
  rm -rf -- "${WORKDIR:?}"
}
trap cleanup EXIT

# the image runs as an unprivileged user that has to read the script
chmod 755 "${WORKDIR}"
printf 'user_patches_main() { echo "hook called"; }\n' >"${WORKDIR}/user-patches.sh"

# read-only as documented in `README.md`
CONTAINER=$(docker run --detach --read-only --tmpfs /var/cache/named:mode=1777 \
  --volume "${WORKDIR}/user-patches.sh:/user-patches.sh:ro" "${IMAGE}")

# `version.bind` is answered by `named` itself, so this needs no network
ATTEMPTS=0
until docker exec "${CONTAINER}" dig +short +time=1 +tries=1 -p 8053 @127.0.0.1 version.bind TXT CH; do
  ATTEMPTS=$((ATTEMPTS + 1))
  if [ "${ATTEMPTS}" -ge 10 ]; then
    docker logs "${CONTAINER}" >&2
    echo 'named does not answer' >&2
    exit 1
  fi
  sleep 1
done

docker logs "${CONTAINER}" 2>&1 | grep -q '^hook called$' || {
  echo 'user_patches_main was not called' >&2
  exit 1
}

echo 'test_image: ok'
