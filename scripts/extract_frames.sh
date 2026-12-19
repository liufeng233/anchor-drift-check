#!/usr/bin/env bash
# Extract stills for anchor drift checking.
# Usage: extract_frames.sh <video> [frames-per-second] [out-dir]
set -euo pipefail

video="${1:?usage: extract_frames.sh <video> [fps] [out-dir]}"
fps="${2:-1}"
out="${3:-frames}"

mkdir -p "$out"
ffmpeg -hide_banner -loglevel error -i "$video" -vf "fps=${fps}" "$out/frame_%04d.png"
echo "extracted $(ls "$out" | wc -l | tr -d ' ') frames to $out/ at ${fps} fps"
echo "next: crop each face to close-up scale and compare against the anchor crop"
