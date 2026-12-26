# Start here

You do this once. Go slowly.

## 1. Watch one video

It installs Git, Python and VS Code. Watch only the one for your computer.

| Your computer | Video | Length |
|---|---|---|
| **Mac** | [Install Git, Python and VS Code on a Mac](https://www.youtube.com/watch?v=8ZIiXg4XOY0) | about 16 min |
| **Windows** | [Install Git, Python and VS Code on Windows](https://www.youtube.com/watch?v=f091sbQSv7I) | about 28 min |

## 2. Get Docker and make

- **Docker Desktop:** install it from [docker.com](https://www.docker.com/products/docker-desktop/), open it, and wait until it says
  it's running.
- **make:** Macs have it. **On Windows,** use Ubuntu inside WSL, and type every command there. In PowerShell, as Administrator, run
  `wsl --install`, restart, and open **Ubuntu**. Then run `sudo apt update && sudo apt install -y make python3-venv`. In Docker
  Desktop, turn on **Settings → Resources → WSL integration** for Ubuntu.

New to the terminal? Do [the Terminal Bridge](https://github.com/Here2ServeU/python-for-ai-ml-systems/blob/main/START-HERE.md#2-the-terminal-bridge)
first. It's short.

## 3. Get the course

```bash
git clone https://github.com/Here2ServeU/agent-platform-course
cd agent-platform-course
make setup
```

**You should see** a list of tools with ✔ or ✘. That's **the course folder**. Run every command from here.

- For **Lessons 1 and 2** you need `git`, `docker`, `python3` and `make`.
- For **Lesson 3**, add `kubectl`, `helm` and `kind`. For **Lesson 4**, add `terraform`.
- A ✘ next to a cloud tool is fine. You need it only for that cloud's lesson.

**You're ready.** See the finished harbor in the **[Welcome](docs/lessons/00-welcome.md)**, or go to
**[Lesson 1: The Cargo (Containers)](docs/lessons/01-the-cargo.md)**.

## Money

Lessons 1 to 4 are free. **A cloud harbor costs money while it runs,** even when nobody uses it. After each cloud lesson, run
`make teardown CLOUD=aws` (or `azure`, or `gcp`). Using someone else's account? Ask first.

## Stuck?

| You see | What it means | Do this |
|---|---|---|
| `make: command not found` | make isn't installed | See step 2 |
| `Cannot connect to the Docker daemon` | Docker is closed, or still starting | Open Docker Desktop, and wait |
| `No rule to make target` | You're in another folder | Run `cd agent-platform-course` |
| `ensurepip is not available` | Ubuntu keeps one piece apart | Run `sudo apt install python3-venv`, then `make setup` again |
