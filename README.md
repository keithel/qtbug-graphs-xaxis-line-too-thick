# Reproducer for Qt Graphs X Axis Line bug

This is a reproducer app to reproduce a Qt Bug.
The Qt bug is that when you render a simple graph with Qt Graphs and show axes,
the main X axis line is thicker than all of the other lines, regardless if you
set the line widths or not.

If you set the line widths, the line will get bigger or smaller, but it will
always be slightly (1px I think) thicker than the other lines.

An aside (another bug) - the axes tick lines do not always match up with the
grid lines.

## Versions affected

This was tested with Qt 6.8.3 and Qt 6.10.0. Both versions have this issue.
