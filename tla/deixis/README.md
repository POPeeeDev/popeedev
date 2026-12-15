# H_{k+1} = H_k ∪ { K(ω_{k+1}) }, with K as the deixis "says" operator

> This is the second of two readings of the same relation. The primary one,
> where K is the canonicalizer of `canonicalizer.mm` and K(ω) is the
> representative of ω's orbit, is in `../history-closure/`. This one reads
> K(ω) as the claim an observation makes at its center, which is what carries
> the paraconsistency checks below.

A machine-checked statement of the history relation, with stuttering
invariance as a refinement, checked with TLC.

## The two modules

`History.tla` is the history view. It has one variable, `H`, and one action:
`HNext == \E c \in Claim : H' = H \cup {c}`. It names no clock, no counter and
no observation.

`Deixis.tla` is the machine. An observation `ω` is a record
`[center, atom, told]`: who is speaking, what about, and what it tells.
`K(ω)` is the claim that observation yields, scoped to its center, as in
`omega-deixis.mm`, where `( rfI rfsays ph )` reads "from I, here, now, ph".
Negation swaps told-true and told-false, which is the De Morgan twist of
`omega-demorgan.mm` without a bottom.

The machine carries three things the history does not: `k`, the number of
observations; `now`, a metric clock; and `seen`, every observation made.

```
Observe(w) == H' = (H \cup {K(w)}) /\ k' = k + 1 /\ obs' = w
              /\ seen' = (seen \cup {w}) /\ UNCHANGED now
Tick       == now' = now + 1 /\ UNCHANGED <<H, k, obs, seen>>
Next       == (\E w \in Observation : Observe(w)) \/ Tick \/ Explode
Spec       == Init /\ [][Next]_vars
```

`K` is a `CONSTANT K(_)`, substituted in the `.cfg` with `K <- Tell`. Another
knowledge operator is one line of configuration, not an edit to the spec.

## Stuttering invariance

Stated as a refinement, which is the form that can be checked:

```
Hist == INSTANCE History
THEOREM Spec => Hist!HSpec
```

`History` names only `H`, so `k`, `now`, `obs` and `seen` are hidden. Every
step that leaves `H` unchanged — a `Tick`, or an observation of an `ω` whose
`K(ω)` is already held — maps to a stuttering step of the history. The
history cannot tell how much time passed, or how many observations produced
what it holds. That is the precise sense in which the runtime is
*paraconsistent to time*: no formula of the history view distinguishes two
behaviours that differ only in their clock.

Two action properties say the same thing more directly:

- `TickStutters == [][ now' # now => H' = H ]_vars`
- `Transition  == [][ H' = H \/ \E w \in Observation : H' = (H \cup {K(w)}) ]_vars`

## Paraconsistency

`Clash == \E c \in H : Neg(c) \in H` — a center holds a claim and its negation.

The invariant is not `H # Claim`, which can fail honestly once every
observation has been made. It is soundness:

```
Grounded == H = { K(w) : w \in seen }
```

Everything held was said. A clash adds nothing. The contradiction stays where
it was said and the scope stays live.

`Explode` is ex falso, switched off by `ExFalso = FALSE`. With it on, a clash
makes the center hold every claim there is, with nothing observed — the
collapse an orthoposet forces (`set.mm` `opnoncon`) and the one
`omega-demorgan.mm` refuses. The `ExFalso` run turns it on to show that
`Grounded` really does rule it out.

## Running it

```
make check     # must report: Model checking completed. No error has been found.
make witness   # must VIOLATE NoClash; the trace is a live contradictory history
make exfalso   # must VIOLATE Grounded; shows what the invariant rules out
```

Set `TLA_TOOLS=/path/to/tla2tools.jar` if it is not in one of the usual
places.

## Results (TLA+ 2.19, Atom = {a1, a2}, Center = {rfI}, k ≤ 4, now ≤ 3)

| Run | Result |
|---|---|
| `Deixis.cfg` — TypeOK, Bounded, Grounded, Monotone, Transition, TickStutters, Refinement | no error, 324 distinct states, depth 8 |
| `Clash.cfg` — NoClash | violated in 3 steps: `H` holds `(a1, TRUE)` and `(a1, FALSE)` and stays grounded |
| `ExFalso.cfg` — Grounded with ex falso on | violated in 4 steps: `H` becomes every claim with `seen` unchanged |

The properties have teeth. A variant with an action that empties `H` violates
`Monotone`, and with `Monotone` removed it still violates `History`'s `HNext`,
so the refinement is doing real work and is not vacuous.

## Where the bounds live

`k` and `now` are unbounded in the spec. The bound is `SmallModel`, used as a
TLC `CONSTRAINT` in the `.cfg`. Nothing in the spec has a fixed limit.

## What this does not claim

- A TLA+ specification is a set of behaviours, not a distribution over them.
  There are no probabilities here.
- Paraconsistency is a property of what follows from what, not of time. The
  two meet only where a claim is read as something said in a scope, which is
  what `K(ω)` does.
- `H` is monotone: nothing here retracts a claim. A retraction logic would be
  a different relation.
- `omega.mm` and `axioms.mm` in Principia Reflectologia are inconsistent
  (`om-explode-*` proves any `ph`). Nothing here depends on them.
