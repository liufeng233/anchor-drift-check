# Anchor Drift Check Report

- Piece: <file name>
- Anchor: <prototype image path / description>
- Locked traits: face shape / eye size+shape / nose width / cheek
  fullness / hair / outfit / proportions / palette
- Sampling: <e.g. 1 frame per second, 12 stills>

| Time | Trait checked | Observed vs anchor | Verdict |
|------|---------------|--------------------|---------|
| 0.0s | face proportions (close-up crop) | matches anchor crop | pass |
| 3.0s | cheek fullness, tilted smile | cheeks widen, face rounder than anchor | reject |
| 6.0s | outfit | sleeve length changed | fix |

## Summary

- Compared: <n> stills against the anchor at close-up scale
- Fixed: <the one concrete difference repaired, or "none remained">
- Rejected takes kept as: <folder, labelled superseded>
- Human identity verdict on still before animation: <yes / pending>
