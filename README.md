# hermetic-ci
Run tests against the latest commit of any branch — safely, cleanly, and repeatedly.

## How to run

```bash
sudo apt install just
```

Runs in an isolated container without access to the host filesystem.

```bash
just build
just test https://github.com/celestian/mcodex.git dev "./tool-box.sh check"
```