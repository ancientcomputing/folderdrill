# Sourced by the release scripts from the repo root. Loads signing settings from
# packaging/signing.env, which stays out of git (see packaging/signing.env.example).
# A variable already set in the environment wins over the file.
if [[ -f packaging/signing.env ]]; then
  while IFS='=' read -r key value; do
    [[ -z "$key" || "$key" == \#* ]] && continue
    [[ -n "${(P)key:-}" ]] && continue
    value="${value%\"}"; value="${value#\"}"
    export "$key=$value"
  done < packaging/signing.env
fi
