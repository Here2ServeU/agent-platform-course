# Lesson 01 — The cargo: one service in one container

**Tag:** `v0.1.0` · **Time:** about 25 minutes · **Map:** 1 of 12 blocks built

> Goal: run the Harbor API on your laptop with one command, and see it tell you where it lives.

---

## 1. SEE IT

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

## 2. UNDERSTAND IT

**Concrete.** A shipping container holds the same cargo whether it sits on a truck, a train, or a ship. The truck doesn't need to know what's inside.

**Picture.**

```
 your code + Python + libraries  ──►  [ container image ]  ──►  runs the same on
                                                                laptop · EKS · AKS · GKE
```

**Real.**

| Metaphor | Plain words | Real term |
|---|---|---|
| the cargo | our app and everything it needs | **container image** |
| the label on the box | where it came from and which version | **image tag** (`harbor-api:local`) |
| the shipping manifest | settings handed in at the dock | **environment variables** |
| the dock worker's checklist | "is it alive? is it ready?" | **health and readiness endpoints** |

Three files do all the work:

- `services/api/app/main.py` — the API: `/healthz`, `/readyz`, `/api/v1/whereami`, `/metrics`
- `services/api/app/config.py` — reads settings from environment variables (no secrets in code, ever)
- `services/api/Dockerfile` — packs the app into a small image that runs as a **non-root** user

---

## 3. BUILD IT

**I do (watch):** open `services/api/app/main.py`. Find `whereami()`. It returns five values, all from `config.py`.

**We do (together):**

```bash
git switch lesson-01-start
make setup        # creates .venv and installs tools (once)
make up           # builds the image and starts it
make logs         # Ctrl+C to stop following
```

Each request prints one JSON log line, like this:

```json
{"time": "...", "level": "INFO", "logger": "harbor-api", "message": "request", "route": "/api/v1/whereami", "method": "GET", "status": 200, "duration_ms": 1.4}
```

**You do (alone):** change `CLUSTER_NAME` in `compose.yaml` to `my-first-dock`, then run `make up` again. Confirm that `whereami` shows the new name. You changed the behavior without touching code.

---

## 4. CHECK IT

```bash
./scripts/smoke.sh
```

You should see:

```
✔ healthz
✔ readyz
{"service":"harbor-api", ... }
```

Compare your work with the answer:

```bash
git diff lesson-01-start..v0.1.0
```

### Stuck?

| You see | Fix |
|---|---|
| `Bind for 0.0.0.0:8080 failed: port is already allocated` | Something else uses port 8080. Run `make down`, or change `"8080:8080"` to `"8081:8080"` in `compose.yaml`. |
| `Cannot connect to the Docker daemon` | Docker Desktop isn't running. Start it, wait for the whale icon to settle, and try again. |

---

## 5. REMEMBER IT

**Recall question (opens lesson 02):** *Why does the app read its cloud name from an environment variable instead of from code?*

**On the map:** the first box is lit, **the cargo** (container image). Everything else in the course carries this box somewhere.

---

### Build-along sheet

| Field | Value |
|---|---|
| Tag | `v0.1.0`: the API runs locally in one command |
| Block added | the cargo / our app in a box / container image |
| Where it lives | the dock · `services/api/` |
| You-do checklist | 1) `make setup` 2) `make up` 3) `curl …/whereami` 4) change `CLUSTER_NAME` 5) `make up` again |
| Checkpoint | `./scripts/smoke.sh` → two ✔ and the JSON |
| Stuck? cards | port 8080 in use · Docker not running |
| Recall question | Why environment variables instead of code? |
| Tiny next step | Run `make help` and read the list of commands (2 minutes) |

### Recording cues

- **30-second demo moment:** `curl …/whereami` showing `"cloud":"local"`, then a cut to the lesson 07 clip showing `"cloud":"gcp"`.
- Keep the terminal font at 18 pt or larger, and keep the map in the corner of the screen.
