# Universality of generalized double circles

## Original statement

Suppose two planar sets in general position have equal sizes and equal hull sizes, and the first has generalized double-circle order type. Every prescribed cyclic bijection of hull vertices extends to a compatible triangulation.

## Source or original work

The Open Problems Project cites Hong Duc Bui for the extension to generalized double circles.

## Definitions and assumptions

Each set has at least three distinct points and no collinear triple. Triangulations cover the convex hull, use all input points and have no extra vertices. Compatibility means a vertex bijection matching triangular faces in both directions. Replace each counterclockwise hull side by a possibly empty chain of interior vertices, using each once. The chain including both endpoints turns strictly clockwise on every ordered triple. Its successive edges are unavoidable in every triangulation. A cyclic map preserves hull adjacency both ways.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Compatible Triangulations

https://raw.githubusercontent.com/edemaine/topp/f351b28cdf824f3863ab526ae230303789cee27f/Problems/P.000038

File SHA-256: 6e40c705ae8840e359738a67f7010b9987e594b737b0a3529c6f3132671034b9

Problem 38, Partial and Related Results, Bui Theorem 7.2

Bui~\cite[Theorem~7.2]{b-ecdt-25} proved another special case: if one of the
point sets has a generalized double-circle order type (a convex polygon with
a shallow inward-bowing convex chain of interior points placed just inside
each hull edge, generalizing the double circle with one point per edge),
then a compatible triangulation exists with every other point set having the
same total and convex-hull sizes, even with a prescribed
cyclic-order-preserving bijection on the convex hulls.
