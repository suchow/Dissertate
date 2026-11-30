# Dissertate Symbols prototype

This experimental font adds U+21E5 (RIGHTWARDS ARROW TO BAR) and U+291E (RIGHTWARDS ARROW WITH TAIL WITH BLACK DIAMOND), plus a normal space for fontspec compatibility. It is separately named Dissertate Symbols. No template loads it by default, and no historical font file is modified. The prototype passed a regular-text visual check and PDF Unicode extraction check. Automatic fallback, math mode, and bold or italic symbols remain unsupported.

## Optional text commands

Place the reviewed `DissertateSymbols-Regular.otf` and this directory's `dissertate-symbols.sty` beside `dissertation.tex`. Add `\usepackage{dissertate-symbols}` after the document class. Use `\DissertateArrowToBar` for U+21E5 and `\DissertateArrowTailDiamond` for U+291E in regular text. The commands select the separate symbol face locally; surrounding text retains its existing font. Literal Unicode characters do not automatically select this face. These files are not included in school ZIPs.

The font retains its OFL license. The loader follows the repository's AGPLv3 license. Keep the supplied `OFL.txt` with any copy of the font. A CI artifact is a temporary review output, not a published font release.

A one-page XeLaTeX check on TeX Live 2025/macOS exercised both commands at 12 and 10.95 points with the reviewed prototype font. Both symbols extracted as their expected Unicode characters. The PDF embedded Garamond for the surrounding text and Dissertate Symbols for the commands. This checks the optional loader; it does not establish support for complete dissertations or other engines.

`arrowright.json` records the outline from `SFD/EBGaramond12-Regular.sfdir/arrowright.glyph` at upstream revision `d04d0f9da5adad27ff0e5947807b80cfe13dc477`. Its source-file SHA-256 is recorded alongside the path commands. The builder preserves that arrow and adds a terminal bar or black diamond. It does not execute upstream build code. The upstream source is at https://github.com/georgd/EB-Garamond/tree/d04d0f9da5adad27ff0e5947807b80cfe13dc477 .

The outline and resulting font are licensed under SIL Open Font License 1.1; see `OFL.txt`. The original copyright notice is retained. The new family name does not claim to be an upstream EB Garamond release. Source-to-binary correspondence with the historical bundled fonts remains unproved.

The dedicated CI workflow installs FontTools 4.61.1 on its runner. It builds the font twice, compares the bytes, verifies the two Unicode mappings and family name, and uploads a temporary review artifact. It creates no release or tag. To build in an environment with that dependency, run `python scripts/build-symbol-font /path/to/new/DissertateSymbols-Regular.otf`. The output directory must exist, and the output file must be new. A failed build may retain a partial output file.
