#!/usr/bin/env bash
# Prints one line for each tool, and ends with an error when one of them does not run.
rc=0
t() { local n=$1 out; shift; if out=$("$@" 2>/tmp/e); then echo "TOOL $n: $(grep -m1 -oE 'v?[0-9]+\.[0-9]+\.[0-9]+' <<< "$out") warnings=$(grep -c 'WARNING: no checksum\|did not install' /tmp/e)"; else echo "TOOL $n: FAILED $(tail -n 2 /tmp/e)"; rc=1; fi; }
export STATEGRAPH_TELEMETRY_ENDPOINT=0
t opa opa version; t opa-0.45.0 env OPA_VERSION=0.45.0 opa version; t opa-0.34.2 env OPA_VERSION=0.34.2 opa version
t kubectl kubectl version --client; t kubectl-v1.29.0 env KUBECTL_VERSION=v1.29.0 kubectl version --client
t vault vault version; t vault-1.15.0 env VAULT_VERSION=1.15.0 vault version
t flyctl flyctl version; t pulumi pulumi version
t oci oci --version; t ansible ansible-playbook --version
t stategraph stategraph --version; t stategraph-4.0.20 env STATEGRAPH_VERSION=4.0.20 stategraph --version
t conftest conftest --version; t conftest-0.62.0 env CONFTEST_VERSION=0.62.0 conftest --version
t checkov checkov --version; t checkov-3.3.10 env CHECKOV_VERSION=3.3.10 checkov --version
mkdir -p /tmp/r/live; echo 'terraform { source = "./m" }' > /tmp/r/live/terragrunt.hcl
if echo '{}' | TERRATEAM_ROOT=/tmp/r terragrunt-config-builder 2>/tmp/e | grep -q '"live"'; then echo "TOOL config-builder: ok"; else echo "TOOL config-builder: FAILED $(tail -n 2 /tmp/e)"; rc=1; fi
exit $rc
