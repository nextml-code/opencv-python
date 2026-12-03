# nextml build: OpenCV 4.14.0 with FFmpeg 9.1

Branch `nextml-ffmpeg9.1` builds `opencv-python-headless==4.14.0.94+ffmpeg9.1`,
published on nextml's package index and shipped in the Deutsche Bahn on-prem
delivery (deepinspection-track-processing-deutsche-bahn, v0.4.5).

Why: the PyPI wheel 4.14.0.94 bundles FFmpeg 8.1.2, which DB's dependency scan
(Grype) flags with two Criticals, CVE-2026-135736 and CVE-2026-135743, fixed
in FFmpeg 9.1, and 63 Highs. No OpenCV 4.x wheel on PyPI has FFmpeg 9.1 yet
(upstream PR opencv/opencv-python#1296). Drop this build once one does.

What differs from upstream's tag `94` (4.14.0.94):

- `opencv`: OpenCV 4.14.0 plus the FFmpeg 9 fixes of its 4.x branch
  (700cd32ffd, 83ed22ca28, c0166c617d, a07749e9ad), on
  nextml-code/opencv branch `4.14.0-ffmpeg9.1`.
- `docker/manylinux2014/Dockerfile_x86_64`: upstream 4.x's, with FFmpeg 9.1
  as in #1296.
- `find_version.py`: the version is fixed to `4.14.0.94+ffmpeg9.1`, a local
  version that cannot be taken for PyPI's 4.14.0.94.

Build: `./nextml-build.sh`, then `wheelhouse/`. Published wheel sha256:
`c553da841a11f4df56bba9ce7aae7b1efe4c8f5a8d0f6570eee6e62704c0d5b3`.

Verified: FFV1 decoding of DB recordings is byte-identical to the PyPI wheel's
and to earlier extracted tiles, and the full pipeline gives byte-identical
output on two DB videos.
