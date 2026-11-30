# Experimental Generic LyX export

This prototype tests export from LyX to a Generic Dissertate project. It is not included in school ZIPs. GUI editing, PDF preview inside LyX, bibliography editing, back matter, and complete dissertations remain unverified.

The custom `dissertate.layout` inherits the standard book layout and maps its class to `Dissertate.cls`. The example uses native document format 643 and layout format 111. The inspected LyX 2.5.3 source defines those formats. The CI prototype targets Ubuntu 26.10 packages `lyx` and `lyx-common` at version `2.5.2-1`; compatibility must be established by the run.

Text fonts remain at their paired defaults, math is `auto`, and non-TeX fonts are enabled. The layout declares that the class provides fontspec. These settings are intended to preserve the class-selected fonts without requesting unicode-math. The exported preamble is checked before compilation.

The CI check creates a fresh LyX user directory and copies the custom layout into its `layouts/` directory before configuration. A packaged Generic project is available through `TEXINPUTS`. LyX exports to an explicit TeX path; XeLaTeX then compiles from the project root. The example calls the existing front-matter hook and retains its external author resources. Its colophon is disabled. The expanded fixture adds one chapter, a short formula, a citation, an appendix reference, and the back-matter hook. The check supplies a short external appendix inside the isolated project. BibTeX and two subsequent XeLaTeX passes resolve the citation and cross-reference. These additions remain unverified until the expanded CI run passes. They do not test native LyX bibliography editing or appendix editing.

The exporter adds English language setup through polyglossia. The inspected PDF retained EB Garamond for the chapter title and body paragraph. That prototype run used the earlier class, whose unavailable Palatino bold shape fell back to Latin Modern for the large chapter numeral. The current class explicitly selects regular Latin Modern for that numeral. The updated class has passed complete Generic example checks, but the LyX export fixture has not been rerun with it. Math symbols may use Computer Modern.

No LyX executable is installed on the laptop by this workflow. The runtime version, executable hash, class-discovery record, export log, generated TeX, paragraph-level font mapping, and PDF are retained as temporary CI artifacts. Inspect those artifacts before claiming support for a configuration.
