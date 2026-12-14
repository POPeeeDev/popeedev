-------------------------------- MODULE History --------------------------------
(***************************************************************************)
(* The history view: a set of claims that only ever grows, one claim at a   *)
(* time.  This module names no clock, no step counter and no observation,   *)
(* so a behaviour of Deixis that advances any of those, without changing H, *)
(* is a stuttering step here.  That is the whole content of "the runtime is *)
(* paraconsistent to time": the history cannot tell how much time passed.   *)
(***************************************************************************)
CONSTANT Claim
VARIABLE H

HInit == H = {}

(* H_{k+1} = H_k \cup { c } *)
HStep(c) == H' = (H \cup {c})

HNext == \E c \in Claim : HStep(c)

HSpec == HInit /\ [][HNext]_H
================================================================================
