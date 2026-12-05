NEON MEDUSA for RStudio
=======================
Seven RStudio themes (one per accent) to match the NEON MEDUSA desktop: true black, flat
tabs with an accent underline, colour-only menus, the same syntax colours as the VS Code and
TeXstudio themes, and the desktop terminal's palette in RStudio's terminal.

  bash install.sh             install all 7, switch to your current accent
  bash install.sh violet      install all 7, switch to violet
  bash install.sh --remove    remove them, switch back to the theme you had

Then open or restart RStudio. The themes also appear in
Tools > Global Options > Appearance > Editor theme as "NEON MEDUSA <Accent>".

Syntax colours
  keywords (function, if, return)   accent          function calls     partner colour
  strings                           green           numbers, TRUE/NA   amber
  parameters                        orange, italic  types / classes    violet
  comments                          dim, italic     operators, ( )     soft grey
  R Markdown headings               accent, bold    **strong**         white, bold

Built from your Dark Alley theme's map of RStudio's parts, with three fixes:
  - popups no longer pinned to a fixed screen position (the old .gwt-PopupPanel rule did that)
  - the active line number isn't a light grey box any more
  - spots that needed forced black text are now dark with light text instead

The Global Options dialog rules use class names from your RStudio build (GNTYACMB...).
If an RStudio update renames them, those few rules simply stop applying; nothing breaks.

make_rstheme.py regenerates the themes if you want to change a colour.
