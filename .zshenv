# Environment for all zsh invocations (login and non-login).
export EDITOR="nvim"
export VISUAL="nvim"
export LANG="en_US.UTF-8"
export HOMEBREW_NO_AUTO_UPDATE="1"
export HOMEBREW_NO_ENV_HINTS="1"
export XDG_CONFIG_HOME="$HOME/.config"
export PNPM_HOME="$HOME/.local/share/pnpm"
# FFF replaces built-in find/grep (survives pi-fff package updates)
export PI_FFF_MODE="override"
# Persist FFF frecency and query history across pi sessions.
export FFF_FRECENCY_DB="$HOME/.pi/agent/fff/frecency.mdb"
export FFF_HISTORY_DB="$HOME/.pi/agent/fff/history.mdb"

export PATH="/Applications/cmux.app/Contents/Resources/bin:$HOME/.opencode/bin:$HOME/.cargo/bin:$HOME/go/bin:$HOME/.local/bin:/usr/local/sbin:$PNPM_HOME:$PATH"

# Cursor agent terminals call this after each command to capture shell state.
# Stub it to avoid "command not found" noise (harmless elsewhere).
dump_zsh_state() { :; }

# cmux sets this before shell init when replaying prior scrollback on relaunch.
# Stash a flag here — cmux unsets the path once it cats the file (after .zshenv).
if [[ -n ${CMUX_RESTORE_SCROLLBACK_FILE-} ]]; then
  export CMUX_DID_RESTORE_SCROLLBACK=1
fi
. "$HOME/.cargo/env"

# Supply chain: refuse Homebrew bottles without a valid build attestation
export HOMEBREW_VERIFY_ATTESTATIONS=1

# T3 Code: no PostHog analytics, relay tracing or OpenTelemetry export.
# GUI launches get these from the io.github.ankushkun.telemetry-off LaunchAgent.
export DO_NOT_TRACK=1
export T3CODE_TELEMETRY_ENABLED=false
export T3CODE_OTEL_SDK_DISABLED=true
export OTEL_SDK_DISABLED=true
