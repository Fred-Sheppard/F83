#set document(title: [F83 User Manual], author: "Fred Sheppard")

#set heading(numbering: "1.")
#show heading.where(level: 1): it => pagebreak(weak: true) + it

#let date_format = "[day] [month repr:long] [year repr:full]"
#let today = datetime.today().display(date_format)

#page(align(center + horizon)[
  #text(size: 32pt)[F83 User Manual]

  #text(size: 20pt)[Fred Sheppard]

  #text(size: 12pt)[Last Updated: #today]
])

= Introduction

#lorem(50)

= Getting Started

== Terminology

#figure(caption: [Terminology], table(
  columns: 2,
  [*Term*], [*Definition*],
  [Token],
  [A single number or operator. To the best of our knowledge, each token takes up exactly 1 byte of space. A script may use 200 bytes/tokens before the input buffer runs out of memory.],

  [Expression], [A token or series of tokens that can be evaluated by the calculator],
  [Script],
  [An expression or series of expressions chained by `:` that can be run by pressing `=` one or more times to produce a result.],

  [Chaining],
  [Using the `:` operator to run multiple expressions in succession. Can be very powerful, but comes at a cost - scripts using chaining will save each expression in history separately - once you evaluate another expression, that script will be gone, and will have to be retyped.],
))

== Settings

- To use `Rnd`, number format must be set to `Fix(0)`.
- By convention, degrees are used as the angle unit to enable larger values to be used with `Pol`.

#let Rec = math.op("Rec")
#let Rnd = math.op("Rnd")

= Operations

== General Operations

#figure(caption: [Setting variables], table(
  columns: 2,
  table.header[*Operation*][*Expression*],
  [$x, y <- A, B$], [$Rec(sqrt(A^2 + B^2), tan^(-1)(B/A))$],
  [$x <- A | A >= 0$], [$Rec(A, 0)$],
  [$x <- A | A <= 0$], [$Rec(A, 180)$],
  [$y <- A | A >= 0$], [$Rec(A, 90)$],
  [$y <- A | A <= 0$], [$Rec(-A, 270)$],
  [$x$++], [$Rec(x + 1, 0)$],
  [$y$++], [$Rec(y + 1, 90)$],
))

#figure(caption: [Comparison], table(
  columns: 2,
  table.header[*Operation*][*Expression*],
  [$x = A$], [$Rnd(10^(-9 abs(A - x)) - .49)$],
))

#figure(caption: [Boolean Logic], table(
  columns: 2,
  table.header[*Operation*][*Expression*],
  [$not A$], [$abs(A - 1)$],
  [$A and B$], [$A B$],
  [$A or B$], [??],
  [$A xor B$], [??],
))

#figure(
  caption: [Other Operators. #footnote()[The $.49$ is to prevent whole numbers from being rounded up. e.g. 1 would get rounded up to 2]],
  table(
    columns: 2,
    table.header[*Operation*][*Expression*],
    [$x mod y$], [$x - y Rnd(x/y - .5)$],
    [$floor(x) | x >= 0$], [$Rnd(x - .5)$],
    [$ceil(x) | x >= 0$], [$Rnd(x + .49)$],
  ),
)

== Termination

When iterating in a loop, it is often useful to halt once a certain condition has been met.
As seen below, these comparisons are often easier to perform than standard comparisons.

Take care when placing the termination expression in the script:
the condition may be different depending on whether you check at the start
or end of the script.

#figure(caption: [Termination Checks], table(
  columns: 3,
  [*Condition*], [*Expression*], [Explanation],
  [$x = A$], [$0 / (A - x)$], [Division by zero],
  [$x >= A$], [$sqrt((A-x) / abs(A-x))$], "Division by zero,
    root of a negative number",
  [$x > A$], [$sqrt((A+1-x) / abs(A+1-x))$], [$x >= A + 1$],
))

= Scripts

== Summation

$
  sum_(x=0)^A f(x) = 0 / (A + 1 - x) + 0 Rec(x + 1, 0) + f(x) "M+"
$


#figure(caption: [Inputs], table(
  columns: 3,
  [*Variable*], [*Description*], [*Initial Value*],
  [$x$], [Counter], [$0$],
  [$A$], [Stopping point (inclusive)], [`{n}`],
  [$M$], [Accumulator], [$0$],
  [$f(x)$], [Function to sum], [N/A],
))

#figure(caption: [Outputs], table(
  columns: 2,
  [*Variable*], [*Description*],
  [$M$], [Sum],
))


= Display

1. Set `Input/Output` to `(3) LineI/LineO`.
2. Set `Multiline Font` to `(2) Small Font`.
3. `7` is used as `Off`, `8` as `On`.
4. *Convention*: `A` will store the empty line: `7777777777`.

#table(
  columns: 2,
  table.header[*Operation*][*Expression*],
  [`line[x] <- On`], [$A + 10^(10 - x)$],
)
