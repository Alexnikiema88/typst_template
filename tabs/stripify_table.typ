// Tabelle im booktabs-Stil (\toprule, \midrule, \bottomrule), \footnotesize
#{
  set text(size: 10pt)
  let s = sym.space.thin
  table(
    columns: 4,
    align: (left, center, center, center),
    inset: (x: 2.12mm, top: 1.38mm, bottom: 0.84mm),
    stroke: none,
    table.hline(stroke: 0.8pt),
    [], [*Gurobi*], [*SCIP*], [ETA],
    table.hline(stroke: 0.5pt),
    [*computation time*], [122.46#s;s], [8,122.56#s;s], [10.52#s;s],
    [GTS render time], [1.58#s;ms], [1.58#s;ms], [0.59#s;ms],
    [GTS restarts], [123,784], [123,784], [185,480],
    [*degenerate triangles*], [2,132], [495,136], [741,920],
    [*additional meshlets*], [1 / 12412], [123], [4 / 75,413],
    table.hline(stroke: 0.8pt),
  )
}
