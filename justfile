default:
    just --list

build:
    podman build -t hermetic-ci .

test repo branch cmd:
    podman run --rm -it \
      --network slirp4netns:allow_host_loopback=false \
      -e REPO_URL={{repo}} \
      -e BRANCH={{branch}} \
      -e TEST_CMD="{{cmd}}" \
      hermetic-ci:latest

clean:
    podman image prune -f
