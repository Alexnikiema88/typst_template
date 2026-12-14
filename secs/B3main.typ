#import "../template/feif.typ": *

= Main Part <Sec:MainPart>

== Testing some math

A regular formula
$ x^2 + y^2 = z^2 $
and another one
$ norm(arrow(x)) = sqrt(sum_(i=0)^n x_i^2 + y_i^2). $

Here is something with matrices:
$ bold(A) = mat(delim: "[", a, b, c; d, e, f)^top. $

An some inline stuff $sum a_i = bold(B)$.

#figure(
  kind: table,
  caption: beschriftung(kurz: [List of Symbols])[Keep a list of symbols in your paper.],
  [],
  // include "../tabs/ListOfSymbols.typ"
) <tab:ListOfSymbols>
