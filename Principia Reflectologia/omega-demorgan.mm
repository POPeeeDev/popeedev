$( ====================================================================== $)
$( OMEGA-DEMORGAN.MM - A live context that holds a contradiction          $)
$( ====================================================================== $)
$(
   omega-deixis.mm keeps an explosion at the deictic center, but the
   center then says everything.  An orthoposet (set.mm ~ df-oposet ) can't
   do better: ~ opnoncon gives ` ( X ./\ ( ._|_ `` X ) ) = .0. ` , so any
   scope holding a claim and its complement is the empty scope.

   This file uses a De Morgan lattice instead, built as a twist structure
   over the scopes U.  A value is a pair ` <. T , F >. ` with T and F
   subsets of U: T is where the claim is told true, F where it is told
   false.  The two are independent, so a scope can be in both.

     meet     <. T , F >. /\ <. S , G >.  :=  <. ( T i^i S ) , ( F u. G ) >.
     join     <. T , F >. \/ <. S , G >.  :=  <. ( T u. S ) , ( F i^i G ) >.
     negation ~ <. T , F >.               :=  <. F , T >.
     bottom   <. (/) , U >.     top   <. U , (/) >.

   A scope s holds a value when s e. T.  Negation is an involution and
   swaps meet and join by definition, so De Morgan's laws hold outright.
   The lattice laws hold componentwise; the theorems below prove them at
   the level of pairs from set.mm's laws for i^i and u. .  What the
   structure lacks is ` x /\ ~ x = bottom ` : ~ dmtw-noncon shows a value
   whose meet with its negation has a non-empty truth support, and
   ~ dmtw-live shows a scope that holds both a claim and its negation
   without holding bottom.  The contradiction stays where it was said,
   and the scope stays live.

   This is Belnap and Dunn's four-valued logic when U has one point:
   <. 1o , 1o >. is "both", <. (/) , (/) >. is "neither".  Entailment in
   it has no ex falso, and it has no implication connective.
$)

$[ set.mm $]

$( Commutativity of meet. $)
dmtw-com $p |- <. ( A i^i B ) , ( C u. D ) >. = <. ( B i^i A ) , ( D u. C ) >. $=
  cA cB cin cB cA cin cC cD cun cD cC cun cA cB incom cC cD uncom opeq12i $.

$( Absorption: x /\ ( x \/ y ) = x . $)
dmtw-abs1 $p |- <. ( A i^i ( A u. B ) ) , ( C u. ( C i^i D ) ) >. = <. A , C >. $=
  cA cA cB cun cin cA cC cC cD cin cun cC cA cB inabs cC cD unabs opeq12i $.

$( Absorption: x \/ ( x /\ y ) = x . $)
dmtw-abs2 $p |- <. ( A u. ( A i^i B ) ) , ( C i^i ( C u. D ) ) >. = <. A , C >. $=
  cA cA cB cin cun cA cC cC cD cun cin cC cA cB unabs cC cD inabs opeq12i $.

$( Distributivity: x /\ ( y \/ z ) = ( x /\ y ) \/ ( x /\ z ) . $)
dmtw-distr $p |- <. ( A i^i ( B u. C ) ) , ( D u. ( E i^i F ) ) >.
               = <. ( ( A i^i B ) u. ( A i^i C ) ) ,
                    ( ( D u. E ) i^i ( D u. F ) ) >. $=
  cA cB cC cun cin cA cB cin cA cC cin cun
  cD cE cF cin cun cD cE cun cD cF cun cin
  cA cB cC indi cD cE cF undi opeq12i $.

$( Unlike ~ opnoncon : with U = 1o , the value x = <. 1o , 1o >. has
   x /\ ~ x = <. ( 1o i^i 1o ) , ( 1o u. 1o ) >. , whose truth support is
   not empty. $)
dmtw-noncon $p |- ( 1o i^i 1o ) =/= (/) $=
  c1o c1o cin c1o c0 c1o inidm 1n0 eqnetri $.

$( A live scope holds a contradiction without exploding: the scope (/)
   lies in the truth support of x /\ ~ x for x = <. 1o , 1o >. , but not in
   the truth support of bottom <. (/) , 1o >. . $)
dmtw-live $p |- ( (/) e. ( 1o i^i 1o ) /\ -. (/) e. (/) ) $=
  c0 c1o c1o cin wcel c0 c0 wcel wn
  c0 c1o c1o cin wcel c0 c1o wcel 0lt1o c1o c1o cin c1o c0 c1o inidm eleq2i mpbir
  c0 noel pm3.2i $.
