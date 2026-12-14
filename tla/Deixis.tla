-------------------------------- MODULE Deixis ---------------------------------
(***************************************************************************)
(* H_{k+1} = H_k \cup { K(omega_{k+1}) }                                    *)
(*                                                                          *)
(* omega is an observation of the configuration space: a center (who is     *)
(* speaking), an atom (what is spoken of) and what the observation tells.   *)
(* K(omega) is the claim that observation yields, scoped to its center, as  *)
(* in omega-deixis.mm: ( rfI rfsays ph ) reads "from I, here, now, ph".     *)
(* H_k is everything claimed so far.  Claims are never retracted.           *)
(*                                                                          *)
(* The machine carries three things the history does not: k, the number of  *)
(* observations, now, a metric clock, and seen, the observations made.      *)
(* Tick advances now alone.  The theorem at the bottom says the history     *)
(* view cannot see any of them.                                            *)
(***************************************************************************)
EXTENDS Naturals, FiniteSets

CONSTANTS
    Atom,       (* what a claim is about                                    *)
    Center,     (* deictic centers; rfI is the one that speaks here         *)
    NoObs,      (* stands for "nothing observed yet"                        *)
    ExFalso,    (* FALSE here; TRUE in the run that shows what ex falso does *)
    K(_)        (* the knowledge operator; Tell below is the default        *)

Observation == [center : Center, atom : Atom, told : BOOLEAN]

(* A claim as told true (sign TRUE) or told false (sign FALSE) at a center. *)
Claim == [center : Center, atom : Atom, sign : BOOLEAN]

(* The default K: an observation yields the claim it tells, at its own      *)
(* center.  Substituted in the .cfg (CONSTANT K <- Tell), so another        *)
(* knowledge operator is one line of configuration, not an edit here.       *)
Tell(w) == [center |-> w.center, atom |-> w.atom, sign |-> w.told]

(* Negation swaps told-true and told-false, as the De Morgan twist of       *)
(* omega-demorgan.mm swaps the truth and falsity supports.  It is an        *)
(* involution and there is no bottom: a center may hold both c and Neg(c).  *)
Neg(c) == [c EXCEPT !.sign = ~c.sign]

VARIABLES
    H,          (* H_k : the claims held so far                             *)
    k,          (* how many observations have been made                     *)
    now,        (* a metric clock, read by nothing                          *)
    obs,        (* omega_k : the observation just made                      *)
    seen        (* every observation made so far                            *)

vars == <<H, k, now, obs, seen>>

ASSUME NoObs \notin Observation

(* A center holds a claim and its negation. *)
Clash == \E c \in H : Neg(c) \in H

TypeOK ==
    /\ H \in SUBSET Claim
    /\ k \in Nat
    /\ now \in Nat
    /\ obs \in (Observation \cup {NoObs})
    /\ seen \in SUBSET Observation

Init ==
    /\ H = {}
    /\ k = 0
    /\ now = 0
    /\ obs = NoObs
    /\ seen = {}

(* H_{k+1} = H_k \cup { K(omega_{k+1}) } *)
Observe(w) ==
    /\ H' = (H \cup {K(w)})
    /\ k' = k + 1
    /\ obs' = w
    /\ seen' = (seen \cup {w})
    /\ UNCHANGED now

(* Time passes.  Nothing else happens. *)
Tick ==
    /\ now' = now + 1
    /\ UNCHANGED <<H, k, obs, seen>>

(* Ex falso, switched off.  With ExFalso = TRUE a clash makes the center    *)
(* hold every claim there is, with nothing observed: this is the collapse    *)
(* that an orthoposet forces (set.mm opnoncon) and that the De Morgan twist  *)
(* of omega-demorgan.mm refuses.  The run in ExFalso.cfg turns it on to      *)
(* show that Grounded below really does rule it out.                         *)
Explode ==
    /\ ExFalso
    /\ Clash
    /\ H' = Claim
    /\ UNCHANGED <<k, now, obs, seen>>

Next ==
    \/ \E w \in Observation : Observe(w)
    \/ Tick
    \/ Explode

(* No fairness: time may stop, and observations need never be made.  The    *)
(* history is a safety property, so nothing here needs to be forced.        *)
Spec == Init /\ [][Next]_vars

--------------------------------------------------------------------------------
(* Properties                                                               *)

(* The claims only ever grow. *)
Monotone == [][H \subseteq H']_vars

(* Every step either leaves the history alone or adds exactly one known      *)
(* claim: this is the transition relation itself, as an action property.     *)
Transition ==
    [][ \/ H' = H
        \/ \E w \in Observation : H' = (H \cup {K(w)}) ]_vars

(* A step of the clock is a stuttering step of the history. *)
TickStutters == [][ now' # now => H' = H ]_vars

(* No more claims than observations. *)
Bounded == Cardinality(H) <= k

(* Paraconsistency, as soundness: everything held was observed.  A clash     *)
(* adds nothing.  This is the formal content of "the contradiction stays     *)
(* where it was said, and the scope stays live" (omega-demorgan.mm).  It is  *)
(* stronger than H # Claim, which can fail honestly once every observation   *)
(* has been made.                                                            *)
Grounded == H = { K(w) : w \in seen }

(* The model's bound on the counters, used as a TLC CONSTRAINT. *)
SmallModel == k <= 4 /\ now <= 3

(* A scope with no clash, for the witness run to refute. *)
NoClash == ~Clash

--------------------------------------------------------------------------------
(* Stuttering invariance, as a refinement.  History names only H, so k, now  *)
(* and obs are hidden; every step that leaves H unchanged, Tick included,    *)
(* maps to a stuttering step there.                                         *)

Hist == INSTANCE History

Refinement == Hist!HSpec

THEOREM Spec => Hist!HSpec
================================================================================
