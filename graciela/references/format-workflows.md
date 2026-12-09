# Format workflows

Keep the supplied source as the authority. Produce the requested editorial profile from that source. Each profile can use a Markdown file with LaTeX formulas as its editable publication source. Convert that file to the requested formats, reusing the user's template and retaining the authoring file for PDF.

## Markdown

Use the target viewer's math dialect. A source meant for Pandoc can use dollars for inline math and double dollars on separate lines for display math. Keep equations outside code spans. Use unique heading anchors or stable equation numbers and check each reference in the intended viewer.

For an offline local preview, write HTML with embedded MathML from the same Markdown file. Render that view in a browser with MathML support and inspect formulas there. For GitHub, use its math syntax and verify the actual target in GitHub when accessible.

**Terminal Local — PowerShell · working directory containing `source.md`.** En una línea:

```powershell
pandoc --from=markdown+tex_math_dollars --to=html5 --standalone --mathml --metadata title=Preview --output preview.html source.md
```

## Word

Convert the editable source to DOCX. If a reference DOCX is supplied, add the Pandoc reference-document option and verify that the actual output preserves the required styles.

**Terminal Local — PowerShell · working directory containing `source.md`.** En una línea:

```powershell
pandoc --from=markdown+tex_math_dollars --to=docx --output result.docx source.md
```

Inspect `word/document.xml` inside the DOCX for Office Math elements in the namespace `http://schemas.openxmlformats.org/officeDocument/2006/math`. Compare the equation count and meaningful structures to the source. Open the file in the target Word version and edit a representative equation in a disposable copy when native editability is required. A convertible alternative needs the user's editability requirements to permit it. Record any formula replaced by an image, along with why.

## PDF

Prefer the available LaTeX engine when it meets the template or publishing requirements. For Windows with Word and no compatible LaTeX engine, export the visually reviewed DOCX to PDF using Word. Record the source file, the DOCX intermediate and renderer versions. Keep the Markdown source and DOCX. Inspect every PDF page for readable formulas, line breaks, glyphs, references and clipping.

When the requested format has no usable route, deliver the available source or formats with the specific blocker and the checks still pending. For other formats, verify the target, tool and editability requirements before promising compatibility.
