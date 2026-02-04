#!/bin/bash
# Firewall initialization script for Kanban-AI devcontainer
# Restricts network access to approved domains only
# But allows full access to host Docker and local services

set -euo pipefail

echo "Initializing firewall rules..."

# Capture Docker DNS server before flushing rules
DOCKER_DNS=$(cat /etc/resolv.conf | grep nameserver | head -1 | awk '{print $2}')
echo "Docker DNS: $DOCKER_DNS"

# Flush existing rules
iptables -F
iptables -X
iptables -t nat -F
iptables -t nat -X
iptables -t mangle -F
iptables -t mangle -X

# Delete existing ipsets
ipset destroy allowed-domains 2>/dev/null || true

# Create ipset for allowed domains
ipset create allowed-domains hash:ip

# Function to safely add IP to ipset
add_ip_to_ipset() {
    local ip=$1
    if [[ $ip =~ ^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
        ipset add allowed-domains "$ip" 2>/dev/null || true
    fi
}

# Function to resolve domain and add IPs
resolve_and_add() {
    local domain=$1
    for ip in $(dig +short "$domain" 2>/dev/null | grep -E '^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$'); do
        add_ip_to_ipset "$ip"
    done
}

# ═══════════════════════════════════════════════════════════════
# ALLOWED DOMAINS
# ═══════════════════════════════════════════════════════════════

ALLOWED_DOMAINS=(
    # ─── Anthropic/Claude ───
    "api.anthropic.com"
    "claude.ai"
    "console.anthropic.com"
    "statsig.anthropic.com"
    "sentry.io"

    # ─── GitHub ───
    "github.com"
    "api.github.com"
    "raw.githubusercontent.com"
    "objects.githubusercontent.com"
    "codeload.github.com"
    "github.githubassets.com"

    # ─── npm/Node.js ───
    "registry.npmjs.org"
    "nodejs.org"
    "yarnpkg.com"

    # ─── Flutter/Dart ───
    "pub.dev"
    "api.pub.dev"
    "storage.googleapis.com"
    "dl.google.com"
    "chrome-infra-packages.appspot.com"
    "dart.dev"
    "api.dart.dev"
    "flutter.dev"

    # ─── Google/Chrome ───
    "www.google.com"
    "accounts.google.com"
    "www.googleapis.com"
    "oauth2.googleapis.com"
    "chromedriver.storage.googleapis.com"
    "edgedl.me.gvt1.com"
    "update.googleapis.com"

    # ─── Android ───
    "maven.google.com"
    "dl.google.com"
    "android.googlesource.com"
    "services.gradle.org"
    "plugins.gradle.org"
    "repo.maven.apache.org"
    "jcenter.bintray.com"

    # ─── Docker Hub ───
    "hub.docker.com"
    "registry-1.docker.io"
    "auth.docker.io"
    "production.cloudflare.docker.com"

    # ─── VS Code/Cursor ───
    "marketplace.visualstudio.com"
    "vscode.blob.core.windows.net"
    "update.code.visualstudio.com"
    "az764295.vo.msecnd.net"

    # ─── Qdrant ───
    "cloud.qdrant.io"

    # ─── OpenAI (embeddings) ───
    "api.openai.com"

    # ─── Python/pip ───
    "pypi.org"
    "files.pythonhosted.org"

    # ─── Playwright ───
    "playwright.azureedge.net"

    # ─── General CDNs ───
    "cdnjs.cloudflare.com"
    "unpkg.com"
    "cdn.jsdelivr.net"
)

echo "Resolving ${#ALLOWED_DOMAINS[@]} domains..."

for domain in "${ALLOWED_DOMAINS[@]}"; do
    resolve_and_add "$domain"
done

# Add GitHub IP ranges
echo "Adding GitHub IP ranges..."
for range in $(curl -s https://api.github.com/meta 2>/dev/null | jq -r '.git[]' 2>/dev/null || echo ""); do
    if [[ $range =~ ^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+/[0-9]+$ ]]; then
        for ip in $(echo "$range" | cut -d'/' -f1); do
            add_ip_to_ipset "$ip"
        done
    fi
done

# ═══════════════════════════════════════════════════════════════
# FIREWALL RULES
# ═══════════════════════════════════════════════════════════════

# Default policies: DROP everything
iptables -P INPUT DROP
iptables -P FORWARD DROP
iptables -P OUTPUT DROP

# Allow loopback (localhost)
iptables -A INPUT -i lo -j ACCEPT
iptables -A OUTPUT -o lo -j ACCEPT

# Allow established/related connections
iptables -A INPUT -m state --state ESTABLISHED,RELATED -j ACCEPT
iptables -A OUTPUT -m state --state ESTABLISHED,RELATED -j ACCEPT

# Allow DNS
iptables -A OUTPUT -p udp --dport 53 -d "$DOCKER_DNS" -j ACCEPT
iptables -A OUTPUT -p tcp --dport 53 -d "$DOCKER_DNS" -j ACCEPT

# Allow SSH
iptables -A OUTPUT -p tcp --dport 22 -j ACCEPT

# Allow HTTP/HTTPS to allowed domains
iptables -A OUTPUT -p tcp --dport 80 -m set --match-set allowed-domains dst -j ACCEPT
iptables -A OUTPUT -p tcp --dport 443 -m set --match-set allowed-domains dst -j ACCEPT

# ═══════════════════════════════════════════════════════════════
# DOCKER/LOCAL NETWORK - Full access
# ═══════════════════════════════════════════════════════════════

# Docker networks (172.x.x.x)
iptables -A OUTPUT -d 172.16.0.0/12 -j ACCEPT
iptables -A INPUT -s 172.16.0.0/12 -j ACCEPT

# Private networks (for Docker host, local services)
iptables -A OUTPUT -d 10.0.0.0/8 -j ACCEPT
iptables -A INPUT -s 10.0.0.0/8 -j ACCEPT

iptables -A OUTPUT -d 192.168.0.0/16 -j ACCEPT
iptables -A INPUT -s 192.168.0.0/16 -j ACCEPT

# Localhost
iptables -A OUTPUT -d 127.0.0.0/8 -j ACCEPT
iptables -A INPUT -s 127.0.0.0/8 -j ACCEPT

# Host gateway (for Docker host communication)
HOST_GW=$(ip route | grep default | awk '{print $3}')
if [[ -n "$HOST_GW" ]]; then
    iptables -A OUTPUT -d "$HOST_GW" -j ACCEPT
    iptables -A INPUT -s "$HOST_GW" -j ACCEPT
fi

echo "Firewall rules initialized!"
echo "  Allowed domains: ${#ALLOWED_DOMAINS[@]}"
echo "  Docker/local networks: FULL ACCESS"

# Quick connectivity test
echo ""
echo "Connectivity test:"
curl -s --max-time 3 https://api.anthropic.com > /dev/null 2>&1 && echo "  [OK] api.anthropic.com" || echo "  [--] api.anthropic.com (may need auth)"
curl -s --max-time 3 https://registry.npmjs.org > /dev/null 2>&1 && echo "  [OK] registry.npmjs.org" || echo "  [FAIL] registry.npmjs.org"
curl -s --max-time 3 https://pub.dev > /dev/null 2>&1 && echo "  [OK] pub.dev" || echo "  [FAIL] pub.dev"
curl -s --max-time 3 https://github.com > /dev/null 2>&1 && echo "  [OK] github.com" || echo "  [FAIL] github.com"

echo ""
echo "Firewall setup complete!"
