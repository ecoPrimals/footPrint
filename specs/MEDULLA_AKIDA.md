# Akida as Medulla

**Law:** The NPU is present under cortex. It watches what it can, helps route tasks to models, and prepares ingress/egress for CPU and GPU traffic. Capabilities stay **OPEN** — a playground burst is evidence, not a ceiling.

## Organ

```
ingress (Cursor / squirrel / Gaia)
        ↓
   MEDULLA (/dev/akida0)     ← watch features · route bias · prep tags
        ↓
   cortex holders             ← eastGate GPU/CPU · northGate GPU · …
        ↓
   egress tags → next watch tick
```

| Class | Meaning |
|---|---|
| `east_fast` | Bias BRAIN (local 4070 / fast tissue) |
| `north_heavy` | Bias HEART (Polaris 5090 / reason) |
| `edge_akida` | Edge-first taste; still may wake cortex for tokens |
| `defer_prep` | Reshape / batch on east, then re-taste |

## Plates

| Path | Role |
|---|---|
| `data/fleet/akida-medulla.json` | route bias absorb |
| `/tmp/akida-play/akida-medulla.json` | live scratch |
| `http://127.0.0.1:11435/medulla` | fleet ear |

## Evolve (DIRECT — no new cron)

```bash
springs/rustChip/scripts/akida-medulla-evolve.sh
# or
cargo run -p akida-driver --example play_medulla --release
```

Fleet proxy reads the plate on refresh and on `/medulla`. `pick_gate` takes medulla bias as hints under sovereign local-only policy.

## Open

How far medulla can co-steer CPU/GPU model I/O (including deeper LLM coupling) is **not closed**. We measure, absorb, evolve.
