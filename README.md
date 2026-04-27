# Opencode Sandbox

Run OpenCode in an isolated Docker sandbox so it can only access the current project directory. 

## Setup

1. Build image

```bash
./build.sh
```

> [!IMPORTANT]
> This builds a docker image with Node and Opencode installed.

2. Add this to your `~/.zshrc`

```bash
opencode() {
  docker run -it --rm \
    -v "$PWD":/workspace \
    -w /workspace \
    opencode-sandbox \
    opencode
}
```

> [!TIP]
> `docker run` starts a new container from an image.
> `-it` gives you an interactive terminal.
> `--rm` deletes the container when you exit (no leftover containers or clutter).
> `-v "$PWD":/workspace` is the most important line - it mounts the folder you are in (`$PWD`) into the container, under `/workspace`. This is the sandbox boundary.
> `-w /workspace` starts you in this directory.
> `opencode-sandbox` is the image you built in step 1, that this container is based on.
> finally, `opencode` drops you into your open code session.


3. In any project

```bash
cd ~/your-new-project && opencode 
```

4. To update Opencode

```bash
./build.sh
```

----

## Note

This is a personal project I built for myself to explore a safer CLI-based agent workflow. 

I’m open-sourcing it in case it’s useful or interesting to others experimenting in the same space.

## Why this exists

I wanted a lightweight, terminal-first way to use CLI coding agents (like OpenCode) without giving them unrestricted access to my machine.

Most AI dev tools today either:
- Run directly on the host machine (fast, but fully trusted access), or
- Live inside heavy IDE environments (feature-rich, but not CLI-native)

This project sits in the middle: it runs OpenCode inside a Docker container and restricts its filesystem access to only the current project directory.

That gave me a few things **I personally cared about**:
- A clear boundary between my system and the agent
- Reproducible environments
- A simple CLI workflow

## Tradeoffs

I intentionally stopped at a “good enough” isolation model rather than building a fully locked-down sandbox.

For example:
- The container still allows network access by default

I chose this balance because:
- I still want the tool to feel like a normal developer workflow
- Many agent capabilities rely on network access (docs, APIs, tooling)
- This is primarily for local development, not adversarial security

## Limitations

This project intentionally prioritizes simplicity and generality over performance optimization.

A key limitation is that dependencies are installed inside the container at runtime. This means that:
- Dependencies must be re-installed on container startup
- It will be slower than fully cached environments

This is personally acceptable - this tool is designed for personal use and experimentation and is not intended for production environments.

In future iterations, this could be extended to support cached builds or project-specific images if startup performance becomes a bottleneck.

