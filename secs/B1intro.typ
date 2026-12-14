#import "../template/feif.typ": *

= Introduction

Here we test some text.

Waltz, bad nymph, for quick jigs vex.

// \rm, \sf, \tt, \bf, \it, \sl, \sc
#text(font: "TeX Gyre Termes")[Waltz, bad nymph, for quick jigs vex.]

#text(font: "Latin Modern Sans 12")[Waltz, bad nymph, for quick jigs vex.]

#text(font: "TeX Gyre Cursor")[Waltz, bad nymph, for quick jigs vex.]

*Waltz, bad nymph, for quick jigs vex.*

_Waltz, bad nymph, for quick jigs vex._

#skew(ax: -9.5deg, reflow: false)[Waltz, bad nymph, for quick jigs vex.]

#smallcaps[Waltz, bad nymph, for quick jigs vex.]

// Die Seite mit \layout (Diagramm der Seitenmaße) gibt es in Typst nicht.
