#import "../template/feif.typ": *

= Results and Discussion <Sec:Evaluation>

We evaluate the performance of our methods on the meshes of Fig.~@fig:meshes[].

#figure(image("../figs/Sketch.svg", width: 100%))

#figure(image("../figs/Sketch.jpg", width: 100%))

#figure(
  {
    set text(size: 6pt)
    image("../figs/meshes.svg", width: 100%)
  },
  caption: beschriftung(kurz: [Test Meshes])[
    $V$ denotes the number of vertices of the input mesh, $T$ the number of triangles and $M$ the number of meshlets coming from Meshoptimizer.
    Meshlets are visualized with randomized colors.
  ],
) <fig:meshes>

#figure(
  include "../tabs/stripify_table.typ",
  caption: beschriftung(kurz: [Comparison for the _Rock_ mesh.])[
    We compare the optimal Gurobi and SCIP solutions against the sub-optimal stuff.
    The CPU computation uses one thread per meshlet and was measured on an AMD Ryzen 9 7950X (16C/32T).
  ],
) <tab:StripifyTable>

#figure(
  image("../figs/PDFTexFigure.svg"),
  caption: beschriftung(kurz: [Vector graphics with fonts rendered by latex])[You can use Latex to render the fonts.],
) <fig:latexfonts>

#figure(
  image("../figs/SVGFigure.svg"),
  caption: beschriftung(kurz: [Vector graphics with fonts directly taken from the file])[You can also use the fonts produced by the SVG file.],
) <fig:svgfonts>

// Im LaTeX-Original haben diese und die nächste Abbildung beide das
// Label fig:pixel; LaTeX verweist dann auf die letzte. Typst erlaubt
// doppelte Labels nicht, deshalb heißt diese hier fig:pixel-graphics.
#figure(
  image("../figs/img.png", width: 100%),
  caption: beschriftung(kurz: [Pixel graphics])[You can also directly include pixel graphics.],
) <fig:pixel-graphics>

#figure(
  image("../figs/SVGFromPowerPoint.svg", width: 100%),
  caption: beschriftung(kurz: [SVG From a PoiwerPoint])[A vector graphics with mixed pixel graphics as svg.],
) <fig:pixel>

Tab.~@tab:StripifyTable[] and Tab.~@tab:ListOfSymbols[] compare our optimal
method achieved with our other method
of Sec.~@Sec:MainPart[] with Gurobi and SCIP against the sub-optimal strip of our
other implementation.
See Figs.~@fig:latexfonts[], Figs.~@fig:svgfonts[], and Figs.~@fig:pixel[] for different types of figures.
Here we test the acronyms.

// Test acronyms
First time we use a #ac("GPU").
Next time, we use a #ac("GPU").
Now, we even have multiple #acp("GPU").
