# Guidance for working with this Harvard dissertation

Check the current [Harvard Griffin GSAS dissertation formatting guidance](https://gsas.harvard.edu/resource/dissertation-formatting-guidance) and the student's department instructions before changing the layout. The guidance links to the GSAS formatting policy and includes recommendations. Check the table of contents, preliminary pages, pagination, margins, and embedded fonts in the PDF.

Harvard requires the signed Thesis Acceptance Certificate as the first page of the submitted PDF. The certificate has no printed page number and is excluded from the preliminary-page count. For submission, add `\harvardacceptancecertificate{certificate.pdf}` after `\documentclass{Dissertate}` in `dissertation.tex`. Replace `certificate.pdf` with the path to the completed certificate. You may omit the certificate while writing. The title page remains i, the copyright page ii, and the abstract page iii.

For Harvard names and marks, consult the [Harvard name and insignia policies](https://trademark.harvard.edu/pages/policies-forms).

Edit `frontmatter/personalize.tex` for the author's details. The main document is `dissertation.tex`; chapters are in `chapters/`. Keep the author's text intact when adjusting layout or metadata. Follow current university and department rules where the template differs, and verify changes in the compiled PDF. The template uses XeLaTeX and BibTeX.

Include an institutional logo or seal only when the applicable dissertation formatting rules require or recommend it. Use the specified mark and placement. When those rules are silent, omit institutional marks.

## Design choices

The house edition retains crimson chapter numerals, right-aligned chapter titles, small caps, and the illustrated colophon. Large numerals explicitly use the installed Latin Modern Roman 17 display face. This preserves the historical tall, light character. Running text retains Garamond old-style figures. GSAS requires body-font captions unless lettering belongs to supplied artwork; this edition uses Garamond captions. Quotations and bibliography entries use single spacing, with a blank line between bibliography entries. Required preliminary wording, adviser placement, pagination, margins, and certificate handling remain school-specific. Departmental instructions may add constraints.

The GSAS resource gives an unqualified 10–12-point size range. The [Registrar’s official sample](https://registrar.fas.harvard.edu/sites/g/files/omnuum1531/files/fasro/files/sample_dissertation_05012023.pdf), dated May 2023, uses a 12-point chapter heading on physical page 8 and 11-point body text on page 9. The sample neither permits nor prohibits larger headings. This edition reads the range as text guidance and retains the house display scale. A format reviewer could apply the range literally; verify the interpretation with the school before submission.
