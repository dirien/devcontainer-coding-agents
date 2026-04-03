FROM docker/sandbox-templates:claude-code-minimal

ARG TARGETARCH

USER root

RUN set -eux; \
    apt-get update && apt-get install -y --no-install-recommends curl ca-certificates && \
    # kubectl
    KUBECTL_VERSION="$(curl -fsSL https://dl.k8s.io/release/stable.txt)" && \
    curl -fsSL "https://dl.k8s.io/release/${KUBECTL_VERSION}/bin/linux/${TARGETARCH}/kubectl" \
         -o /usr/local/bin/kubectl && \
    chmod +x /usr/local/bin/kubectl && \
    # helm
    curl -fsSL https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 | bash && \
    # pulumi (installs to /root/.pulumi/bin as root, move to /usr/local/bin)
    curl -fsSL https://get.pulumi.com | sh && \
    mv /root/.pulumi/bin/* /usr/local/bin/ && \
    rm -rf /root/.pulumi && \
    # cleanup
    apt-get clean && rm -rf /var/lib/apt/lists/*

USER agent
