#!/usr/bin/env zsh
set -u

SCRIPT_NAME="${0:t}"
CHECK_SCOPE="all"
SHOW_INSTALL_COMMANDS=false

usage() {
  cat <<'EOF'
Apple Vision Pro developer environment doctor.

Usage:
  ./scripts/avp-doctor.zsh [--check SCOPE] [--show-install-commands] [--help]

Scopes:
  prerequisites  Check macOS, architecture, Python, Git, and network basics.
  toolchain      Check active developer directory, Xcode, SDKs, and Simulator runtimes.
  device         Print device/simulator discovery status without collecting private identifiers.
  all            Run every check. Default.

Safety:
  This script reports local state and suggested commands. It does not install tools,
  change xcode-select, modify signing, touch keychains, pair devices, or collect secrets.
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --help|-h)
      usage
      exit 0
      ;;
    --check)
      if [[ $# -lt 2 ]]; then
        print -u2 "--check requires a scope"
        exit 2
      fi
      CHECK_SCOPE="$2"
      shift 2
      ;;
    --check=*)
      CHECK_SCOPE="${1#--check=}"
      shift
      ;;
    --show-install-commands)
      SHOW_INSTALL_COMMANDS=true
      shift
      ;;
    *)
      print -u2 "Unknown argument: $1"
      usage
      exit 2
      ;;
  esac
done

case "$CHECK_SCOPE" in
  all|prerequisites|toolchain|device) ;;
  *)
    print -u2 "Unknown scope: $CHECK_SCOPE"
    usage
    exit 2
    ;;
esac

section() {
  print ""
  print "== $1 =="
}

ok() {
  print "[ok] $1"
}

warn() {
  print "[warn] $1"
}

info() {
  print "[info] $1"
}

suggest() {
  print "[suggest] $1"
}

command_exists() {
  command -v "$1" >/dev/null 2>&1
}

show_install_commands() {
  section "Suggested setup commands"
  print "Install full Xcode from the Mac App Store or Apple Developer downloads."
  print "After installing Xcode, select it explicitly if needed:"
  print "  sudo xcode-select -s /Applications/Xcode.app/Contents/Developer"
  print ""
  print "Install this repository's docs dependencies:"
  print "  python3 -m venv .venv"
  print "  source .venv/bin/activate"
  print "  python -m pip install -r requirements.txt"
}

check_prerequisites() {
  section "Machine prerequisites"

  if command_exists sw_vers; then
    local macos_version
    macos_version="$(sw_vers -productVersion 2>/dev/null || true)"
    ok "macOS version: ${macos_version:-unknown}"
  else
    warn "sw_vers not found; cannot report macOS version."
  fi

  local arch
  arch="$(uname -m 2>/dev/null || true)"
  ok "Architecture: ${arch:-unknown}"

  if command_exists git; then
    ok "Git: $(git --version)"
  else
    warn "Git is not available on PATH."
    suggest "Install Git or full Xcode command line tools."
  fi

  if command_exists python3; then
    ok "Python: $(python3 --version 2>&1)"
  else
    warn "python3 is not available on PATH."
    suggest "Install Python 3 before running repository validation scripts."
  fi

  if command_exists curl; then
    if curl -Is --max-time 8 https://developer.apple.com/ >/dev/null 2>&1; then
      ok "Network: developer.apple.com reachable."
    else
      warn "Network: developer.apple.com did not respond within the timeout."
      suggest "Check captive portals, VPNs, firewalls, or institutional network policy."
    fi
  else
    warn "curl is not available; skipping network reachability check."
  fi
}

check_toolchain() {
  section "Xcode and visionOS toolchain"

  if command_exists xcode-select; then
    local developer_dir
    developer_dir="$(xcode-select -p 2>/dev/null || true)"
    if [[ -n "$developer_dir" ]]; then
      ok "Active developer directory: $developer_dir"
      if [[ "$developer_dir" == *CommandLineTools* ]]; then
        warn "Active developer directory is Command Line Tools, not full Xcode."
        suggest "Install full Xcode and run: sudo xcode-select -s /Applications/Xcode.app/Contents/Developer"
      fi
    else
      warn "xcode-select did not return an active developer directory."
    fi
  else
    warn "xcode-select is not available."
  fi

  if command_exists xcodebuild; then
    local xcode_version_output
    xcode_version_output="$(xcodebuild -version 2>&1)"
    if [[ $? -eq 0 ]]; then
      ok "xcodebuild version:"
      print "$xcode_version_output" | sed 's/^/  /'
    else
      warn "xcodebuild failed:"
      print "$xcode_version_output" | sed 's/^/  /'
      suggest "Full Xcode is required for visionOS development."
      return
    fi

    local sdks_output
    sdks_output="$(xcodebuild -showsdks 2>&1)"
    if print "$sdks_output" | grep -Eiq 'visionOS|xros'; then
      ok "visionOS SDK entries found in xcodebuild -showsdks."
    else
      warn "No visionOS SDK entries found in xcodebuild -showsdks."
      suggest "Install a Xcode version and visionOS platform/runtime that support the target app."
    fi
  else
    warn "xcodebuild is not available."
  fi

  if command_exists xcrun; then
    local runtimes_output
    runtimes_output="$(xcrun simctl list runtimes 2>&1)"
    if [[ $? -eq 0 ]] && print "$runtimes_output" | grep -iq 'vision'; then
      ok "visionOS Simulator runtime appears in simctl runtimes."
    else
      warn "No visionOS Simulator runtime found through simctl."
      suggest "Install the visionOS Simulator runtime from Xcode Settings."
    fi
  else
    warn "xcrun is not available."
  fi
}

check_device() {
  section "Simulator and device discovery"

  if command_exists xcrun; then
    info "Available Simulator devices that mention Apple Vision or vision:"
    xcrun simctl list devices 2>/dev/null | grep -Ei 'vision|Apple Vision' || print "  No matching Simulator devices reported."
  else
    warn "xcrun is not available; cannot query Simulator devices."
  fi

  info "For physical Apple Vision Pro pairing, use Xcode Devices and Simulator."
  info "This script intentionally does not print serial numbers, device identifiers, Apple IDs, or signing details."
}

print "Apple Vision Pro developer environment doctor"
print "Scope: $CHECK_SCOPE"

if [[ "$CHECK_SCOPE" == "all" || "$CHECK_SCOPE" == "prerequisites" ]]; then
  check_prerequisites
fi

if [[ "$CHECK_SCOPE" == "all" || "$CHECK_SCOPE" == "toolchain" ]]; then
  check_toolchain
fi

if [[ "$CHECK_SCOPE" == "all" || "$CHECK_SCOPE" == "device" ]]; then
  check_device
fi

if [[ "$SHOW_INSTALL_COMMANDS" == true ]]; then
  show_install_commands
fi

print ""
print "Done. Review warnings before changing system, account, signing, or device settings."

