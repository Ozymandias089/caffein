# ☕ Caffein — Please Stay Awake, Render

Caffein is a simple shell script that periodically pings a public API
to prevent Render free-tier services from going idle.

It also logs every request result so you can see **exactly when and how**
the service went down during demos or presentations.

---

## ✨ Features

- Prevents Render services from sleeping
- Periodic health check via `curl`
- Appends logs to a daily file
- Warns immediately on non-200 responses
- No dependencies (pure bash)

---

## 🚀 How to Use

1. Clone the repository

```bash
git clone https://github.com/yourname/caffein.git
cd caffein
````

2. Edit the configuration variables in `caffein.sh`

```bash
BASE_URL="https://your-api-domain.onrender.com"
ENDPOINT="/api/health"        # Must be a public endpoint
API_NAME="health"             # Identifier used in logs
INTERVAL_SEC=300              # Interval in seconds (default: 5 minutes)

# Log dump location (script directory)
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOG_DIR="$ROOT_DIR/logs"

```

3. Run the script

```bash
chmod +x caffein.sh
./caffein.sh
```

Stop it with `Ctrl + C` when your demo or presentation ends.

---

## 📝 Log Format

Logs are appended daily to:

```
logs/YYYY-MM-DD-health.txt
```

Each line follows this format:

```
YYYY-MM-DD HH:MM:SS-health-STATUS_CODE
```

Example:

```
2026-01-07 14:55:00-health-200
2026-01-07 15:05:00-health-503
```

Non-200 responses are also highlighted in the terminal as warnings.

---

## ⚠️ Notes

* This script is intended for **development, demos, and presentations**
* Continuous usage may violate free-tier policies — use responsibly
* The endpoint must be publicly accessible without authentication

---

## 📄 License

MIT
