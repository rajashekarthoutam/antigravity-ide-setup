---
name: video-editing-pipeline
description: Programmatic and CLI-driven open-source video editing using Remotion, FFmpeg, Motion Canvas, Whisper/faster-whisper, Editly, MoviePy, and LosslessCut. Use when creating, trimming, transcoding, captioning, normalizing audio, or automating video generation pipelines.
metadata:
  origin: god-mode-research
---

# Open-Source & Programmatic Video Editing Pipeline

Use this skill for automated, reproducible, CLI-first video editing, motion graphics, subtitling, and media processing.

## 1. Tool Selection Matrix

| Task | Best Tool | Language / Interface |
| :--- | :--- | :--- |
| **React/UI-driven data videos & templates** | **Remotion** | TypeScript / React + CLI |
| **Trimming, transcoding, filters, muxing, audio** | **FFmpeg** / **FFprobe** | CLI (`ffmpeg`, `ffprobe`) |
| **Code/math/technical explainer animations** | **Motion Canvas** | TypeScript + headless CLI |
| **Offline AI transcription & word timestamps** | **Whisper / faster-whisper** | Python / CLI |
| **Declarative JSON multi-clip assembly** | **Editly** | Node.js / JSON + FFmpeg |
| **Quick Python clip scripting** | **MoviePy** | Python |
| **Lossless GUI keyframe cutting** | **LosslessCut** | Desktop + FFmpeg backend |

## 2. Production FFmpeg Recipes

### Inspect Streams First
```bash
ffprobe -v error -show_format -show_streams input.mp4
```

### Lossless Trim & Concat (No Re-encode)
```bash
ffmpeg -ss 00:01:10 -to 00:02:45 -i input.mp4 -c copy trim.mp4
# Concat via list.txt (each line: file 'clip.mp4')
ffmpeg -f concat -safe 0 -i list.txt -c copy merged.mp4
```

### High-Quality Web/Social Export (H.264 + AAC + EBU R128 Audio)
```bash
ffmpeg -i input.mp4 \
  -vf "scale=1920:1080:force_original_aspect_ratio=decrease,pad=1920:1080:(ow-iw)/2:(oh-ih)/2" \
  -af "loudnorm=I=-16:TP=-1.5:LRA=11" \
  -c:v libx264 -preset slow -crf 18 -pix_fmt yuv420p \
  -c:a aac -b:a 192k -movflags +faststart output.mp4
```
*Use `-c:v h264_nvenc -cq 19` when NVIDIA NVENC hardware acceleration is available.*

### Silence Detection & Removal
```bash
ffmpeg -i input.mp4 -af "silencedetect=noise=-35dB:d=0.6" -f null -
```

## 3. Whisper Auto-Captioning + Burn-In

1. Transcribe offline to `.srt`:
   ```bash
   whisper input.mp4 --model medium --output_format srt --output_dir ./subs
   ```
   *(Or use `faster-whisper` in Python for 4x faster CTranslate2 inference.)*
2. Burn styled subtitles into video:
   ```bash
   ffmpeg -i input.mp4 -vf "subtitles=subs/input.srt:force_style='FontName=Inter,FontSize=22,PrimaryColour=&H00FFFFFF,OutlineColour=&H00000000,Outline=2'" -c:a copy captioned.mp4
   ```

## 4. Remotion & Motion Canvas Workflows

- **Remotion**:
  - Scaffold: `npx create-video@latest`
  - Parameterized CLI render: `npx remotion render src/index.ts MainComp out/video.mp4 --props='{"title":"Launch"}'`
  - Deterministic frame rendering (`useCurrentFrame()`, `spring()`, `interpolate()`). Never use CSS transitions or `setTimeout` inside Remotion frames.
- **Motion Canvas**:
  - Scaffold: `npm init @motion-canvas@latest`
  - Author scenes with generator functions (`yield* circle().scale(2, 0.8)`), export headlessly via CLI.

## 5. Verification Checklist

Before delivering any rendered video:
1. Run `ffprobe` on output to confirm non-zero duration, expected resolution, `yuv420p` pixel format (for universal browser/player compatibility), and audio stream presence.
2. Check `-movflags +faststart` is applied for web-delivered MP4s so playback starts immediately.
3. Verify audio loudness (`loudnorm` target `-16 LUFS` stereo / `-14 LUFS` web) without clipping (`TP <= -1.5 dBTP`).
