# Format workflows

Keep the supplied source as the authority. Produce the requested editorial profile from that source. Each profile can use a Markdown file with LaTeX formulas as its editable publication source. Convert that file to the requested formats, reusing the user's template and retaining the authoring file for PDF.

## Markdown

Use the target viewer's math dialect. A source meant for Pandoc can use dollars for inline math and double dollars on separate lines for display math. Keep equations outside code spans. Use unique heading anchors or stable equation numbers and check each reference in the intended viewer.

For an offline local preview, write HTML with embedded MathML from the same Markdown file. Render that view in a browser with MathML support and inspect formulas there. For GitHub, use its math syntax and verify the actual target in GitHub when accessible.

Run in PowerShell or a macOS shell from the directory containing `source.md`.

```text
pandoc --from=markdown+tex_math_dollars --to=html5 --standalone --mathml --metadata title=Preview --output preview.html source.md
```

## Word

Convert the editable source to DOCX. If a reference DOCX is supplied, add the Pandoc reference-document option and verify that the actual output preserves the required styles.

Run from the directory containing `source.md`.

```text
pandoc --from=markdown+tex_math_dollars --to=docx --output result.docx source.md
```

Inspect `word/document.xml` inside the DOCX for Office Math elements in the namespace `http://schemas.openxmlformats.org/officeDocument/2006/math`. Compare the equation count and meaningful structures to the source. Open the file in the target Word version and edit a representative equation in a disposable copy when native editability is required. A convertible alternative needs the user's editability requirements to permit it. Record any formula replaced by an image, along with why.

## PDF

For a PDF composed with LaTeX, keep the Markdown file as the editable master and generate an intermediate `.tex` file with Pandoc. Tectonic is a lightweight LaTeX engine that downloads the support files needed by the document on first use. Install it separately and verify `tectonic --version` before exporting. From the directory containing `source.md`, run:

```text
pandoc --from=markdown+tex_math_dollars --standalone --to=latex --variable=geometry:margin=0.75in --output=source.tex source.md
tectonic source.tex
```

This produces `source.pdf` beside the intermediate. The margin is a starting point for the Graciela pilot; adjust it to the supplied template and page design. Keep both `source.md` and `source.tex` with the PDF when reproducibility matters. If the document has custom macros, a template, citations, or images, include and test those inputs in the `.tex` build as well. Tectonic fetches package support files as needed, so its first build requires network access; later builds may use its local cache. Record the Tectonic and Pandoc versions and whether the build used the network. Inspect every PDF page for readable formulas, line breaks, glyphs, references and clipping.

If no LaTeX engine is available, the brief permits Word as the PDF renderer, and the installed version supports PDF export, use Word to export the visually reviewed DOCX. Record the source file, the DOCX intermediate and renderer versions. Keep the Markdown source and DOCX.

When the requested format has no usable route, deliver the available source or formats with the specific blocker and the checks still pending. For other formats, verify the target, tool and editability requirements before promising compatibility.

## HTML reports

For an offline report in a browser supporting native MathML, convert inline and display TeX to MathML at export time. The bundled [report template](../assets/report.html) embeds its styles and uses the source's first heading as the visible title. Set the document language and browser title to match the report. From the source directory, supply the path to the installed template:

```text
pandoc --from=markdown+tex_math_dollars --to=html5 --standalone --mathml --template="PATH_TO_GRACIELA/assets/report.html" -M lang=es -M "pagetitle=Informe técnico" -o report.html source.md
```

Replace `PATH_TO_GRACIELA` with the path to the installed Graciela package. For user templates preserve heading structure, language, viewport and math markup. Package any linked images or fonts for offline delivery. If the target mandates MathJax or KaTeX, select that renderer, include its required scripts, styles and fonts locally for offline use, and verify its macros and accessibility in that browser. Compare the rendered equations with the source, resolve internal links, inspect the accessibility tree and check narrow layout and zoom. Reopen with network access blocked before declaring offline support.

## PowerPoint presentations

Structure the source around one point per slide. With the pilot layout, a level-one heading opens a section and each level-two heading starts a content slide. Keep equations in TeX and give slide headings unique anchors for cross-references. If a results slide clips its evidence paragraph, move the paragraph and its citation to a dedicated slide. Recheck the links and the rendered layout after export.

```text
pandoc --from=markdown+tex_math_dollars --to=pptx --slide-level=2 -o slides.pptx source.md
```

Use the supplied PowerPoint theme with `--reference-doc` when applicable. Inspect the slide XML for native Office Math, check slide jump targets and review each rendered slide at presentation size. In a disposable copy edit a symbol inside an equation in the target version of PowerPoint, save it, and confirm the change survives as native math. Record the version and any exceptions. When native editing is required, a picture alone leaves the requirement open. If the brief allows an SVG fallback, identify the affected formulas and retain their editable source.
