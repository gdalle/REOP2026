#set document(
  title: "Packing problems",
  author: "Guillaume Dalle",
)

#set text(
  font: "New Computer Modern",
  size: 12pt,
)

#set par(
  justify: true,
)

#set page(numbering: "1")

#set math.equation(numbering: "(1)")

#show title: set align(center)
#show title: set block(below: 1em)

#set heading(numbering: "1.a")

#show heading: set block(below: 1em)
#show link: set text(fill: blue)
#show link: underline

#title(context document.title)

#outline()

= Knapsack


The knapsack problem considers a set of $n$ items with weights $w_1, ..., w_n$ and values $v_1, ..., v_n$, of which a subset must be selected to fill a knapsack with capacity $c$.

== Exact solution

ILP formulation:
$ max_(x in {0, 1}^n) sum_(i=1)^n v_i x_i quad "s.t." quad sum_(i=1)^n w_i x_i <= c $
Dynamic programming algorithm:
$ V(c, n) = max {V(c, n-1), V(c-w_n, n-1) + v_n} $

_Exercise: Prove that the knapsack problem is NP-hard (you can use the fact that subset sum is NP-complete). But then how can there be a polynomial dynamic programming algorithm?_

_Solution:_
We reduce subset sum to the decision version of knapsack.
Given the integers $a_i$, we take item weights equal to item values $w_i = v_i = a_i$.
Finding a subset $S$ such that $sum_(i in S) a_i = t$ amounts to filling a knapsack such that $sum_(i in S) w_i <= t$ and $sum_(i in S) v_i >= t$.

== Heuristics

The continuous relaxation of the ILP has several interesting properties.
First, it can be easily solved without the simplex algorithm.
Second, it comes with an approximation guarantee.

_Exercise: Show that if items are sorted by decreasing $v_i / w_i$, then there is an optimal solution such that the selection variable $x$ is a decreasing sequence with at most one fractional entry. Deduce a simple algorithm to compute a continuous optimum._

_Solution:_
If $x$ isn't a decreasing sequence, find $i < j$ such that $x_i < x_j$.
Increasing $x_i$ and decreasing $x_j$ while preserving $w_i x_i + w_j x_j$ leads to an equally good solution.
The same reasoning shows that we want to select the first few items as much as possible, which points to a solution of the form $x^* = (1, ..., 1, f, 0, ..., 0)$.
Let $k$ be the largest integer such that $sum_(i = 1)^k w_i <= c$ (we assume the items are sorted as above).
We define:
$
  x_i^* = cases(
    1 & "if" i < k,
    (c - sum_(j < k) w_j) / w_k & "if" i = k,
    0 & "if" i > k,
  )
$

_Exercise: Show that for the $x^*$ defined above, $sum_(i=1)^n v_i x_i >= "OPT"/2$, where $"OPT"$ is the optimal value of the ILP._

_Solution:_
$"OPT"$ is upper-bounded by $sum_(i=1)^k v_i$.
Since ${1, ..., k-1}$ and ${k}$ are both feasible solutions, and since the sum of their values is $sum_(i=1)^k v_i$, at least one of them has value $>= (sum_(i=1)^k v_i)/2 >= "OPT"/2$

= Bin packing

The bin packing problem considers a set of $n$ items with weights $w_1, ..., w_n$, which must be distributed into bins of equal capacity $c$.
The objective is to minimize the total number of bins.

Applications: optimal storage (in warehouses) or transport (in trucks). There are often additional geometric constraints (2D, 3D).
It is also called cutting stock, due to the application for cutting paper or wood.

This problem is NP-hard.

== Exact solution

_Exercise: Give a simple lower bound for the value of the bin packing problem._

_Solution:_ It takes at least $sum_i w_i / c$ bins, and therefore at least $ceil(sum_i w_i / c)$ bins.

_Exercise: Model this problem as an ILP._

_Solution:_
We need an a-priori bound on the maximum number of bins necessary, say $k$.
The formulation uses activation variables on each bin $j in [k]$:
$
  min_(x, y) quad & sum_(j=1)^k y_j \
      "s.t". quad & sum_(j=1)^k x_(i, j) = 1 quad forall i \
                  & sum_(i=1)^n w_i x_(i, j) <= c y_j quad forall j \
                  & x_(i, j) in {0, 1}, y_j in {0, 1} quad forall (i, j)
$

_Exercise: Show that if all the weights satisfy $w_i > c/3$, the problem becomes polynomial._

== Heuristics

Here are a few heuristics:

- NEXT-FIT: Assign items by filling bins one after the other, never looking back.
- FIRST-FIT: Assign items by putting each one in the first bin where it fits.
- FIRST-FIT-DECREASING: First sort the items by decreasing weight, then apply FIRST-FIT.


*Theorem*: NEXT-FIT finds a solution with value $<= 2 "OPT" - 1$.

_Proof:_ Let $k$ be the number of bins in the solution found by NEXT-FIT.
By definition, adding the next item to a given bin makes it overflow.
So if we group bins 2 by 2, then we see that the total weight of each pair is $> c$.
Summing over pairs of bins, we get
$ sum_(i=1)^n w_i >= sum_(j = 1)^(floor(k/2)) sum_(i "assigned" \ "to" 2j \ "or" 2j+1) w_i > c floor(k/2) $
which can be rewritten
$ (k-1)/2 <= ceil(sum_i w_i / c) - 1 <= "OPT" - 1 $
by the trivial lower bound.

*Theorem*: FIRST-FIT finds a solution with value $<= 17/10 "OPT"$. FIRST-FIT-DECREASING finds a solution with value $<= 3/2 "OPT"$, and there is no better polynomial approximation unless P = NP.

Why are the first two algorithms still interesting in practice?
How can these heuristics help with the ILP formulation?

= Facility location

The facility location problems decides where to build facilities to best deliver a set of clients.
The input data is a set of potential facility locations $i in I$ with fixed installationc cost $f_i$, a set of clients $j in J$ with delivery cost $c_(i j)$.
One must select a subset $S subset I$ of facilities to open, and an assignment $sigma : S |-> J$ of facilities to clients.

It is NP-hard.

== Exact solution

We have seen the ILP formulation before.
Let's try the capacitated version.

== Heuristics

Local search algorithm: drop, add or swap facilities and assign each client to the cheapest facility.
How do we encode a solution?
What changes with capacities?

= Homework

- Exercise 13.3
- Exercise 14.2
- Register on the project website (`riffifi.com`)
