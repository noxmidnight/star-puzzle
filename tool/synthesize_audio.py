#!/usr/bin/env python3
"""Synthesize tiny CC0-style WAV SFX + ambient loop for Star Puzzle."""

from __future__ import annotations

import math
import os
import struct
import wave

OUT = os.path.join(os.path.dirname(__file__), "..", "assets", "audio")


def write_wav(path: str, samples: list[float], rate: int = 22050) -> None:
    with wave.open(path, "w") as w:
        w.setnchannels(1)
        w.setsampwidth(2)
        w.setframerate(rate)
        frames = b"".join(
            struct.pack("<h", max(-32767, min(32767, int(s * 32767))))
            for s in samples
        )
        w.writeframes(frames)


def tone(freq: float, dur: float, rate: int = 22050, amp: float = 0.35, fade: float = 0.02):
    n = int(rate * dur)
    fade_n = int(rate * fade)
    samples = []
    for i in range(n):
        env = 1.0
        if i < fade_n:
            env = i / max(1, fade_n)
        elif i > n - fade_n:
            env = (n - i) / max(1, fade_n)
        samples.append(amp * env * math.sin(2 * math.pi * freq * (i / rate)))
    return samples


def mix(parts: list[tuple[list[float], int]]) -> list[float]:
    length = max((s + len(p) for p, s in parts), default=0)
    out = [0.0] * length
    for p, s in parts:
        for i, v in enumerate(p):
            out[s + i] += v
    peak = max((abs(x) for x in out), default=1.0) or 1.0
    if peak > 1.0:
        out = [x / peak * 0.95 for x in out]
    return out


def main() -> None:
    os.makedirs(OUT, exist_ok=True)
    write_wav(os.path.join(OUT, "pick.wav"), tone(880, 0.06, amp=0.3) + tone(1320, 0.04, amp=0.2))
    pour = mix([
        (tone(520, 0.12, amp=0.25), 0),
        (tone(390, 0.14, amp=0.22), int(22050 * 0.05)),
        (tone(260, 0.1, amp=0.18), int(22050 * 0.1)),
    ])
    write_wav(os.path.join(OUT, "pour.wav"), pour)
    win = mix([
        (tone(523.25, 0.15, amp=0.28), 0),
        (tone(659.25, 0.15, amp=0.28), int(22050 * 0.12)),
        (tone(783.99, 0.18, amp=0.3), int(22050 * 0.24)),
        (tone(1046.5, 0.28, amp=0.26), int(22050 * 0.36)),
    ])
    write_wav(os.path.join(OUT, "win.wav"), win)

    rate = 22050
    n = int(rate * 4.0)
    amb = []
    for i in range(n):
        t = i / rate
        a = 0.08 * math.sin(2 * math.pi * 110 * t)
        b = 0.06 * math.sin(2 * math.pi * 164.81 * t)
        c = 0.04 * math.sin(2 * math.pi * 220 * t + 0.3)
        pulse = 0.65 + 0.35 * math.sin(2 * math.pi * 0.25 * t)
        edge = 1.0
        fade = int(rate * 0.15)
        if i < fade:
            edge = i / fade
        elif i > n - fade:
            edge = (n - i) / fade
        amb.append((a + b + c) * pulse * edge)
    write_wav(os.path.join(OUT, "ambient.wav"), amb, rate=rate)
    print("Wrote audio to", os.path.abspath(OUT))


if __name__ == "__main__":
    main()
