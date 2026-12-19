# Mock Ticket: Application Cannot Reach a Named Service

## Reported issue

A user reports that a browser-based service cannot be reached by name.

## Initial evidence

- The Windows device is running and has a connected network interface.
- The first connectivity check returned `False` but did not identify the failed layer.

## Hypothesis

The failure could be caused by DNS resolution or by TCP port 443 being unreachable after resolution.

## Tests

1. Run a DNS query for the target name.
2. Only after DNS succeeds, test TCP port 443 to the resolved target.
3. Record each result independently.

## Root cause in the simulated case

The target uses the reserved `.invalid` top-level domain, so DNS resolution fails intentionally.

## Resolution

Replace the invalid target with the correct service hostname, then rerun the layered checks.

## Verification

The diagnostic report identifies the DNS layer as the failed layer instead of returning only a generic connectivity failure.