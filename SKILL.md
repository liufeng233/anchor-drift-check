---
name: anchor-drift-check
description: Check AI-generated images and videos against a locked identity anchor (face, outfit, proportions) frame by frame before delivery. Use when a character must stay the same person across generations, episodes, or poses, and sparse sampling keeps missing drift.
---

# Anchor Drift Check

AI video generators drift. The first frame matches your character, the
tenth quietly becomes someone else. This skill is a pre-delivery gate:
every generated piece is compared against the locked anchor, at close-up
scale, before anyone calls it done.

## 1. Name the anchor before you generate

- Identify the locked anchor first: one prototype image (or a small set)
  that defines the character.
- Write down what it fixes: face shape, eye size/shape, nose width,
  cheek fullness, hair, outfit, proportions, palette.
- The anchor is ground truth. Correct new output toward it, never toward
  an earlier generated frame — that frame may already carry drift, and
  checking against it only proves consistency with the drift.
- No anchor, no pass. If none exists, ask for one instead of claiming
  the result "looks consistent".

## 2. Extract frames, compare side by side

- For video, extract stills covering start, middle, end, and every
  segment boundary. Dense beats sparse: one frame per second minimum
  when identity matters. Sparse sampling is how drift ships.
- Compare each still against the anchor in a fixed order: face, hair,
  outfit, proportions, props, background.
- Name one concrete difference per still ("face rounder than anchor",
  "sleeve length changed"), never a general "looks fine".
- A locked trait that differs = reject or repair, even if the piece
  looks good on its own.

## 3. Faces: close-up crops, proportions first

- Crop every face to close-up scale before judging. A face that looks
  right in a full-body frame has not passed — small in frame, the model
  reinvents it.
- Compare the crop against the anchor crop at the same scale.
- Judge proportions before features: eye size and shape, face length,
  nose width, cheek fullness. A correct mole or eyeliner never passes a
  face whose proportions moved.
- Check two expressions: a neutral front-facing frame and a tilted
  smiling frame, both cropped close. Smiling and tilting hide hollowing
  and widen cheeks; a large smile with teeth showing can redraw the
  face. If the identity is locked, keep expressions restrained.
- A measured ratio is a screen, not a pass. An outline ratio cannot see
  cheek flesh distribution, so a passing number never overrules a
  visual failure at crop scale.

## 4. Still before animation

- Never animate a portrait straight into a new pose. Generate a still in
  the target pose first, verify it by proportions against the anchor,
  and get a human identity verdict on that still before animating.
- Animation amplifies whatever the still got wrong.

## 5. Motion, sound, file spec

- Expressions stay inside the range the brief allows; a big expression
  must not redraw the face.
- Camera moves, poses, and timing follow the storyboard, including the
  final frame and any freeze hold.
- If sound was promised, probe the delivered file for an audio track
  (e.g. `ffprobe`). Never deliver a silent file as finished.
- Verify size, dimensions, transparency, loop behaviour, and frame
  delays by decoding the file, not by trusting the generator's report.

## 6. Verdict: pass, fix, or reject — and show the check

- Deliver only what passed every anchor comparison. Say which stills
  you compared and what each showed.
- Show the compared frames and the one concrete difference you fixed,
  or state that none remained.
- Keep rejected versions, labelled superseded, so a later generation
  never reuses one as an anchor.
- Record the anchor used and the check result next to the delivered
  files, so the next episode starts from the same standard.
- A human rejection of a take your check passed is data: record the
  exact trait they named and add it to the next check. Do not defend
  the pass.

## Report template

If `examples/report-template.md` is present, use it. Otherwise write the
same table inline. One row per checked still: timestamp, anchor trait,
observed difference, verdict.
