# Market Volatility Circuit Breaker Trap

Protocol-grade Drosera circuit breaker for lending, perp, vault, and collateral markets.

It monitors price velocity, sustained movement, oracle/TWAP divergence, liquidity collapse, oracle age, and protocol exposure. Moderate isolated movement is alert-only; critical movement or risk-amplified conditions trigger close-only mode, pause new borrowing, and safety mode.

Security properties include strict fixed windows, manual non-reverting decoding, explicit degraded-read alerts, idempotent response handling, target validation, and post-response containment verification.

## Detection and response boundary

- Moderate isolated price velocity is alert-only.
- Critical price movement is actionable.
- Oracle/TWAP divergence is actionable.
- Liquidity collapse is actionable.
- Volatility combined with high borrow utilization is actionable.
- Stale oracle plus divergence is actionable.

The response only pauses new risk. It enables close-only mode, pauses new borrowing, and activates safety mode, preserving safer unwind paths.

## Trust and deployment assumptions

The adapter must normalize oracle and AMM prices to the same units and expose bounded liquidity and exposure metrics. Thresholds are demo defaults and must be calibrated per asset, market depth, oracle cadence, and liquidation design.

```bash
forge test
forge test --fuzz-runs 5000
forge build --sizes
```
