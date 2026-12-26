# Lesson 1: The Cargo (Containers)

about 25 minutes* · free, on your own computer · version `v0.1.0`

> **Core idea:** Pack it once. Run it anywhere.

**Before you start:** finish [START-HERE.md](../../START-HERE.md).
Type every command exactly as written, from the course folder.

## The story

A shipping container holds the same cargo whether it sits on a truck, a train, or a ship. The truck doesn't need to know what's inside.

**Your station:** number 1 of 12. You pack the cargo.

```text
[PACK] -> check -> practice -> draw -> AWS -> Azure -> Google -> berths -> crew -> logbook -> tower -> seal
```

**Three steps today:**

1. **Build** the box, and start it
2. **Ask** it where it lives
3. **Change** a setting, not the code

## See it first

Run this, then open the link:

```bash
make up
curl http://localhost:8080/api/v1/whereami
```

Expected output:

```json
{"service":"harbor-api","version":"0.1.0","cloud":"local","region":"laptop","cluster":"docker-compose"}
```

By lesson 07 the **same container** answers `"cloud":"aws"`, `"azure"`, and `"gcp"`. Nothing in the code changes. Only the settings around it change.

---

## New words

| In the harbor | Plain words | Real word |
|---|---|---|
| The cargo | our app and everything it needs | **container image** |
| The shipping manifest | settings handed in at the dock | **environment variables** |
| The dock worker's checklist | "is it alive? is it ready?" | **health and readiness endpoints** |

<details>
<summary>More words, for later in this lesson</summary>

- **image tag** (`harbor-api:local`): where it came from and which version *(the label on the box)*
</details>

Three files do all the work:

- `services/api/app/main.py` — the API: `/healthz`, `/readyz`, `/api/v1/whereami`, `/metrics`
- `services/api/app/config.py` — reads settings from environment variables (no secrets in code, ever)
- `services/api/Dockerfile` — packs the app into a small image that runs as a **non-root** user

## The picture

```
 your code + Python + libraries  ──►  [ container image ]  ──►  runs the same on
                                                                laptop · EKS · AKS · GKE
```

---

## Build it

**Guess first:** the app doesn't know where it is. What will it say when you ask?

**First, look.** Open `services/api/app/main.py`. Find `whereami()`. It returns five values, all from `config.py`.

**Now start it:**

```bash
make setup        # creates .venv and installs tools (once)
make up           # builds the image and starts it
make logs         # Ctrl+C to stop following
```

Each request prints one JSON log line, like this:

```json
{"time": "...", "level": "INFO", "logger": "harbor-api", "message": "request", "route": "/api/v1/whereami", "method": "GET", "status": 200, "duration_ms": 1.4}
```

---

## Break it, then fix it

Tell the box a lie. In `compose.yaml`, change `CLOUD_PROVIDER: local` to `CLOUD_PROVIDER: moon`. Then run:

```bash
make up
curl http://localhost:8080/api/v1/whereami
```

**You should see** `"cloud":"moon"`. The app believes what it's told. It has no idea where it really is, and that's the point:
**the same box can go anywhere, but a wrong setting is still wrong.** Put `local` back, and run `make up` again.

## Lab

**Your job:** give your dock a name, without touching the code.

Change `CLUSTER_NAME` in `compose.yaml` to `my-first-dock`, then run `make up` again. Confirm that `whereami` shows the new name. You changed the behavior without touching code.

## Checkpoint

```bash
./scripts/smoke.sh
```

You should see:

```
✔ healthz
✔ readyz
{"service":"harbor-api", ... }
```

## Stuck?

| You see | What it means | Do this |
|---|---|---|
| `Bind for 0.0.0.0:8080 failed: port is already allocated` | Another program uses that door | Something else uses port 8080. Run `make down`, or change `"8080:8080"` to `"8081:8080"` in `compose.yaml`. |
| `Cannot connect to the Docker daemon` | Docker is closed, or still starting | Docker Desktop isn't running. Start it, wait for the whale icon to settle, and try again. |

## Self-check

1. Why does the app read its cloud name from a setting, and not from the code?
2. What do `/healthz` and `/readyz` ask?

<details><summary>Answers</summary>

1. So the same box runs everywhere. Only the setting changes.
2. Are you alive? Are you ready?
</details>

## Teach it back

Say it to someone in one sentence, in your own words. Start with: "I pack my app in a container because..."

## Your win

**One command starts your platform's first piece.** Tick it off in [PROGRESS.md](../../PROGRESS.md).

Go to **[Lesson 2: The Inspection Station (Tests and CI)](02-the-inspection-station.md)**.

\* Planned or practice numbers, until they're measured.

---

📚 Part of **ARK Agent Platform**, a T2S course. Get every course at
**[transformed2succeed.com/membership](https://www.transformed2succeed.com/membership)**.
