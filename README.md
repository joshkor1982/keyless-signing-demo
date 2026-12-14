# keyless-signing-demo

Throwaway demo of Sigstore keyless signing and provenance with Fulcio.

A GitHub Actions workflow builds a tiny image, pushes it to GHCR, then uses
`cosign` to sign it and attach SLSA provenance using the workflow's own OIDC
identity. There is no long-lived signing key. Fulcio issues a short-lived
certificate bound to the workflow identity, and the signature plus the
provenance attestation are recorded in the public Rekor transparency log.

To verify, see the commands in the repo's Actions run summary or the notes
that came with this scaffold. Verification checks the signing identity
(this repo's workflow) and the SLSA predicate (source repo and commit),
not a public key.

This repo exists only to demonstrate the mechanism. The image does nothing.
