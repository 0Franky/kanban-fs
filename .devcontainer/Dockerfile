# Kanban-AI Development Container
# Node.js + Flutter + Claude Code + Docker + Chrome/Playwright

FROM node:22

# Build arguments
ARG TZ=Europe/Rome
ARG CLAUDE_CODE_VERSION=latest
ARG GIT_DELTA_VERSION=0.18.2
ARG ZSH_IN_DOCKER_VERSION=1.2.0
ARG FLUTTER_VERSION=stable

# Set timezone
ENV TZ=${TZ}
RUN ln -snf /usr/share/zoneinfo/$TZ /etc/localtime && echo $TZ > /etc/timezone

# Install locale
RUN apt-get update && apt-get install -y locales \
    && sed -i '/en_US.UTF-8/s/^# //g' /etc/locale.gen \
    && locale-gen
ENV LANG=en_US.UTF-8
ENV LANGUAGE=en_US:en
ENV LC_ALL=en_US.UTF-8

# Install system dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    # Basic tools
    git \
    gh \
    nano \
    vim \
    less \
    jq \
    fzf \
    zsh \
    unzip \
    gnupg2 \
    sudo \
    curl \
    wget \
    ca-certificates \
    # Network/firewall tools
    iptables \
    ipset \
    iproute2 \
    dnsutils \
    # Build tools (for node-pty)
    build-essential \
    python3 \
    # Flutter dependencies
    xz-utils \
    libglu1-mesa \
    # X11 for GUI apps
    xvfb \
    x11-utils \
    # Clean up
    && rm -rf /var/lib/apt/lists/*

# Install Chrome for Playwright/browser automation
RUN curl -fsSL https://dl.google.com/linux/linux_signing_key.pub | gpg --dearmor -o /usr/share/keyrings/google-chrome.gpg \
    && echo "deb [arch=amd64 signed-by=/usr/share/keyrings/google-chrome.gpg] http://dl.google.com/linux/chrome/deb/ stable main" > /etc/apt/sources.list.d/google-chrome.list \
    && apt-get update \
    && apt-get install -y google-chrome-stable \
    && rm -rf /var/lib/apt/lists/*

# Install git-delta
RUN curl -L https://github.com/dandavison/delta/releases/download/${GIT_DELTA_VERSION}/git-delta_${GIT_DELTA_VERSION}_amd64.deb -o /tmp/git-delta.deb \
    && dpkg -i /tmp/git-delta.deb \
    && rm /tmp/git-delta.deb

# Install Flutter SDK (fallback if host Flutter not available)
ENV FLUTTER_HOME=/opt/flutter
ENV PATH="${FLUTTER_HOME}/bin:${PATH}"

RUN git clone https://github.com/flutter/flutter.git -b ${FLUTTER_VERSION} --depth 1 ${FLUTTER_HOME} \
    && git config --global --add safe.directory ${FLUTTER_HOME} \
    && ${FLUTTER_HOME}/bin/flutter precache --no-android --no-ios --no-web \
    && ${FLUTTER_HOME}/bin/flutter config --no-analytics \
    && chown -R node:node ${FLUTTER_HOME}

# Setup npm global directory for non-root user
ENV NPM_CONFIG_PREFIX=/usr/local/share/npm-global
ENV PATH="${NPM_CONFIG_PREFIX}/bin:${PATH}"
RUN mkdir -p ${NPM_CONFIG_PREFIX} \
    && chown -R node:node ${NPM_CONFIG_PREFIX}

# Install zsh-in-docker
RUN sh -c "$(curl -fsSL https://raw.githubusercontent.com/deluan/zsh-in-docker/v${ZSH_IN_DOCKER_VERSION}/zsh-in-docker.sh)" -- \
    -t robbyrussell \
    -p git \
    -p fzf \
    -p docker \
    -p command-not-found

# Create commandhistory directory (as root)
RUN mkdir -p /commandhistory && chown node:node /commandhistory

# Install global npm packages as node user
USER node

# Create Claude directories structure
RUN mkdir -p ~/.claude/plugins/marketplaces \
    && mkdir -p ~/.claude/projects \
    && mkdir -p ~/.local/bin

# Install Claude Code via NATIVE INSTALLER (recommended, no Node.js dependency)
# See: https://docs.anthropic.com/en/docs/claude-code/getting-started
RUN curl -fsSL https://claude.ai/install.sh | bash \
    && echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc \
    && echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.zshrc

# Install other npm tools
RUN npm install -g \
    playwright \
    cloc \
    typescript

# Install Playwright browsers
RUN npx playwright install chromium

# Setup bash history persistence
RUN SNIPPET="export PROMPT_COMMAND='history -a' && export HISTFILE=/commandhistory/.bash_history" \
    && touch /commandhistory/.bash_history \
    && echo "$SNIPPET" >> "/home/node/.bashrc" \
    && echo "$SNIPPET" >> "/home/node/.zshrc"

# Ensure Claude native install is in PATH
ENV PATH="/home/node/.local/bin:${PATH}"

# Setup aliases
RUN echo '\n\
# Flutter aliases\n\
alias fpg="flutter pub get"\n\
alias fclean="flutter clean"\n\
alias ftest="flutter test"\n\
alias fanalyze="flutter analyze"\n\
alias frun="flutter run"\n\
alias brb="dart run build_runner build --delete-conflicting-outputs"\n\
\n\
# Claude aliases\n\
alias c="claude"\n\
alias c-dsp="claude --dangerously-skip-permissions"\n\
\n\
# MCP server aliases\n\
alias mcp-start="cd /workspace/kanban-ai-mcp && npm run start:http"\n\
alias mcp-dev="cd /workspace/kanban-ai-mcp && npm run dev:http"\n\
\n\
# Docker aliases (uses host Docker)\n\
alias dps="docker ps"\n\
alias dpa="docker ps -a"\n\
alias dstop="docker stop"\n\
alias drm="docker rm"\n\
\n\
# Chrome/Playwright\n\
alias chrome="google-chrome-stable --no-sandbox"\n\
' >> /home/node/.zshrc

USER root

# Copy scripts
COPY init-firewall.sh /usr/local/bin/init-firewall.sh
COPY setup-host-tools.sh /usr/local/bin/setup-host-tools.sh
RUN chmod +x /usr/local/bin/init-firewall.sh /usr/local/bin/setup-host-tools.sh

# Allow node user to run specific commands without password
RUN echo "node ALL=(ALL) NOPASSWD: /usr/local/bin/init-firewall.sh, /usr/local/bin/setup-host-tools.sh, /bin/chown, /bin/chmod" >> /etc/sudoers.d/node-sudo

# Create docker group (will be matched to host docker group)
RUN groupadd -g 999 docker 2>/dev/null || true \
    && usermod -aG docker node 2>/dev/null || true

# Set working directory
WORKDIR /workspace

# Switch to non-root user
USER node

# Default command
CMD ["zsh"]
