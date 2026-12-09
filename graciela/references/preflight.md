# Preflight before export

Identify the operating system, shell, permitted output directory, target viewer, reference template and fonts. Locate candidate tools in the current environment and capture their versions. A format requires a generation route and an inspection route. Use representative inline and display formulas for a minimal generation check when the environment permits it.

Record each capability as available, unavailable in the current environment, or unverified. Continue with available routes and report any remaining checks. Ask before installing tools or modifying environment configuration.

| Target | Check before a full export |
|---|---|
| Markdown | Confirm the target viewer recognizes the source's delimiters and macro subset. Generate a small preview with inline math and display math and inspect both. |
| DOCX | Confirm the converter, template and Word or other target editor are accessible. Generate a small DOCX and check for native Office Math and rendering. |
| PDF | Confirm a LaTeX engine or an editor with PDF export. Generate a page with a representative formula and make sure a viewer can render it. |
| HTML | Identify browser, offline requirements, math renderer and local resources. Open a sample with a representative macro in the target browser. |
| PPTX | Identify PowerPoint version, slide size, template and equation editability requirements. Open a sample and edit a formula in a copy. |

Use PowerShell tool discovery on Windows and shell-native discovery on macOS or Linux. Record versions from observed outputs or installed binary metadata. A tool on PATH can still fail to start. Classify a working converter with an unavailable target viewer as partial capability.
