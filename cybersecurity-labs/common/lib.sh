# Shared helpers, sourced by the lab scripts. Not meant to be run on its own.
LAB_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# need tool1 tool2 ...  -> stop with a clear message if a tool is missing
need() {
  for c in "$@"; do
    command -v "$c" >/dev/null 2>&1 || {
      echo "Missing tool: $c   (see docs/PREREQUISITES.md)" >&2
      exit 1
    }
  done
}

# flask_bin -> prints the path of the Flask program inside the shared virtual environment
flask_bin() {
  if [ -x "$LAB_ROOT/venv/bin/flask" ]; then
    echo "$LAB_ROOT/venv/bin/flask"
  else
    echo "Flask is not set up yet. From the repository root, run: ./setup.sh" >&2
    return 1
  fi
}

# say "text" -> print a heading line
say() { printf '\n==> %s\n' "$*"; }

# wait_http URL [max_seconds] -> wait until a web server answers (any HTTP status counts)
wait_http() {
  local url="$1" max="${2:-90}" n=0
  until curl -s -o /dev/null "$url"; do
    n=$((n + 2))
    if [ "$n" -ge "$max" ]; then
      echo "Timed out waiting for $url. If this is a Docker lab, run: docker logs <container-name>" >&2
      return 1
    fi
    sleep 2
  done
}
