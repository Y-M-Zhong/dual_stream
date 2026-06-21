# Dual-Stream Paper Repository

This repository contains the LaTeX sources for the ECCV 2026 submission:

`Global Logic and Local Search: Dual-Stream Multimodal In-Context Learning for Verifiable Industrial Anomaly Detection`

## Files

- `main.tex`: main paper
- `ma.tex`: supplementary / appendix
- `main.bib`: bibliography
- `*.pdf`, `*.png`: figure assets used by the paper
- `eccv.sty`, `eccvabbrv.sty`, `llncs.cls`, `splncs04.bst`: required style files

## Build

This repository uses a user-local TinyTeX installation at `/home/dengrunzhi/.TinyTeX`.
The helper script [`build.sh`](/home/dengrunzhi/dual_stream/build.sh) prepends the correct TeX binary path automatically.

Compile the main paper:

```bash
./build.sh main
```

Compile the appendix:

```bash
./build.sh ma
```

Compile both:

```bash
./build.sh all
```

## Notes

- Figure assets are referenced from the repository root.
- The repository was cleaned to remove duplicate image copies and unused template documentation files.
- The current review build uses ECCV's recommended `pagebackref` hyperref setting.
