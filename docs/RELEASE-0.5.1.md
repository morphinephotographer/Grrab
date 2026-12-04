# Grrab 0.5.1

- New ginger cat paw icon with green Grrab lettering and a Liquid Glass style base.
- Lettering centered within 1% of the icon canvas center; transparent exterior cleaned of disconnected pixels.
- All ICNS sizes regenerated from the same 1024 px source.
- Reproducible release packaging with an explicit source allowlist and no preferences, clipboard history, screenshots, caches or development logs.

## Verification

The release passes 45 deterministic regression checks and the separate history validation suite. The app signature, ZIP integrity and DMG checksums were verified. This is an Apple silicon build for macOS 14+, ad hoc signed and not notarized.

## Publication privacy review

Reviewed current source, every unique text blob across the four existing commits on the only public branch, commit author emails, and the previous 0.5.0 ZIP matching its published SHA-256. No credentials, private emails or phone numbers were found. Commit emails use GitHub noreply.

The previous ZIP contained two workspace paths in its validation log; a replacement ZIP removes those paths. New archives exclude development logs entirely. The copyright holder name remains in the MIT license and existing public history. This review does not cover other repositories, forks, prior downloads or GitHub caches.
