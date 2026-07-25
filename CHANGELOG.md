# Changelog

## 0.5.0-alpha.2

- Versioned the canonical production Experiences root public key directly in
  Android source so Maven AAR and source builds use identical trust material.
- Removed release-time BuildConfig key injection; CI now verifies the committed
  Ed25519 SPKI fingerprint without mutating the artifact.
- Public APIs and Experiences Protocol V2 fixtures are unchanged.

## 0.4.0-alpha.1

- Verified Experiences bootstrap manifests with keyed Ed25519 signatures over
  the collector-provided signed payload; unsigned compatibility manifests are
  never used at runtime.
- Added fail-closed verification outcomes for missing/unknown keys, invalid
  signatures, and expired signed manifests.
- Bound every verified signed manifest to the configured source key, blocked
  unsafe/insecure Experience deep-link schemes, and gated personalized
  decisions on a server-accepted `identify` binding.
- Made manual Experience delivery handle-based with idempotent render,
  impression, action, and dismissal reporting.
- Kept exposure identifiers out of the renderable `WtsExperience` model and
  hardened HTTPS deep-link actions to require an explicit host allowlist.

## 0.3.0-alpha.1

- Added Mobile Protocol V3 built-in `screen` events.
- Added explicitly opt-in wts.is Experiences V1 delivery.
- Added contextual/personalized consent, native modal and bottom-sheet rendering, and manual mode.
- Added typed safe-action allowlists and action/availability callbacks.
- Added visibility-qualified impressions and persistent idempotent interaction retry.
- Added opt-in SDK Test Session V1 pairing, diagnostics, isolated probes, and
  explicit test-only Experience impression/action reporting.

## 0.2.0-alpha.1

- Upgraded event delivery to Mobile Protocol V2 while preserving App Link and Install Referrer behavior.
- Added consent-gated Identity V1 operations: `identify`, `updateUser`, `setReportedAttribution`, and `resetIdentity`.
- Added persistent, idempotent identity mutations that flush before queued events.
- Preserved the installation UUID across logout while rotating profile and session identity.
- Reset the server-side profile binding when profile consent is denied.
- Preserved opaque external user IDs and retried retryable batch rejections.
- Added stable public error codes for native and cross-platform callers.

## 0.1.0-alpha.1

- Initial public alpha with App Link resolution, Play Install Referrer deferred deep links, typed errors, persistent event/revenue queue, bounded cache and explicit flush.
