$( ====================================================================== $)
$( OMEGA-DEIXIS.MM - Reflectology claims indexed by a deictic center       $)
$( ====================================================================== $)
$(
   omega.mm states six encodings outright, and each of them lets set.mm
   prove every wff (see om-explode-* there).  This file states the same
   six at a deictic center instead: ` ( rfI rfsays ph ) ` reads "from I,
   here, now, ph holds".  ` rfI ` is the center; any other class is
   another person, place or time.

   The context obeys only two rules: modus ponens inside it (~ ax-dxk) and
   every theorem of set.mm holds in it (~ ax-dxn).  There is no rule
   ` ( A rfsays ph ) -> ph ` , so nothing leaves a context, and nothing
   relates one context to another.

   Result: at the center the claims still blow up, and ~ dx-explode-27
   and its siblings prove ` ( rfI rfsays ph ) ` for every ph.  The
   explosion stays there.  ~ dx-model-k , ~ dx-model-n and ~ dx-model-at
   show in set.mm that reading ` ( A rfsays ph ) ` as
   ` ( A = rfI \/ ph ) ` makes every axiom below a theorem of set.mm.
   Under that reading every context other than rfI says exactly what is
   true, so this file proves no wff outside a context that set.mm does not
   already prove, and no claim about any other context that set.mm cannot
   prove of it.

   The price: the center believes everything.  A rule saying a context
   is consistent, ` -. ( A rfsays F. ) ` , would bring the explosion back
   out (~ dx-explode-27 gives ` ( rfI rfsays F. ) ` ).
$)

$[ set.mm $]

$c rfsays rfI rfOmega rftheta $.

$( A context says a wff. $)
wrfsays $a wff ( A rfsays ph ) $.
$( The deictic center: I, here, now. $)
crfI $a class rfI $.
$( Reflectology's configuration space. $)
crfOmega $a class rfOmega $.
$( Reflectology's transformation. $)
crftheta $a class rftheta $.

$( Modus ponens inside a context. $)
ax-dxk $a |- ( ( A rfsays ( ph -> ps ) )
             -> ( ( A rfsays ph ) -> ( A rfsays ps ) ) ) $.

${
  ax-dxn.1 $e |- ph $.
  $( Every theorem holds in every context. $)
  ax-dxn $a |- ( A rfsays ph ) $.
$}

$( Axiom 1 at the center (omega.mm ~ ax-om1 ). $)
ax-dx1 $a |- ( rfI rfsays rfOmega = (/) ) $.
$( Axiom 2 at the center (omega.mm ~ ax-om2 ). $)
ax-dx2 $a |- ( rfI rfsays E. x x e. rfOmega ) $.
$( Axiom 4 at the center (omega.mm ~ ax-om4 ). $)
ax-dx4 $a |- ( rfI rfsays ( rftheta = rftheta -> ph ) ) $.
$( Axiom 27 at the center (omega.mm ~ ax-om27 ). $)
ax-dx27 $a |- ( rfI rfsays ( ( ph -> ph ) -> ph ) ) $.
${
  $d x ph $.
  $( Axiom 34 at the center (omega.mm ~ ax-om34 ). $)
  ax-dx34 $a |- ( rfI rfsays ( ph -> A. x ph ) ) $.
$}
$( Self-duality at the center (omega.mm ~ thm-om-selfdual ). $)
ax-dxsd $a |- ( rfI rfsays ( ( ph <-> ph ) -> ph ) ) $.

$( ====================================================================== $)
$( THE EXPLOSIONS STAY AT THE CENTER                                      $)
$( ====================================================================== $)

$( Axiom 27 makes the center say anything. $)
dx-explode-27 $p |- ( rfI rfsays ph ) $=
  wph wph wi crfI wrfsays wph crfI wrfsays
  wph wph wi crfI wph id ax-dxn
  wph wph wi wph wi crfI wrfsays
  wph wph wi crfI wrfsays wph crfI wrfsays wi
  wph ax-dx27 wph wph wi wph crfI ax-dxk ax-mp
  ax-mp $.

$( Self-duality makes the center say anything. $)
dx-explode-sd $p |- ( rfI rfsays ph ) $=
  wph wph wb crfI wrfsays wph crfI wrfsays
  wph wph wb crfI wph biid ax-dxn
  wph wph wb wph wi crfI wrfsays
  wph wph wb crfI wrfsays wph crfI wrfsays wi
  wph ax-dxsd wph wph wb wph crfI ax-dxk ax-mp
  ax-mp $.

$( Axiom 4 makes the center say anything. $)
dx-explode-4 $p |- ( rfI rfsays ph ) $=
  crftheta crftheta wceq crfI wrfsays wph crfI wrfsays
  crftheta crftheta wceq crfI crftheta eqid ax-dxn
  crftheta crftheta wceq wph wi crfI wrfsays
  crftheta crftheta wceq crfI wrfsays wph crfI wrfsays wi
  wph ax-dx4 crftheta crftheta wceq wph crfI ax-dxk ax-mp
  ax-mp $.

$( Axioms 1 and 2 together make the center say anything. $)
dx-explode-12 $p |- ( rfI rfsays ph ) $=
  vx cv crfOmega wcel vx wex crfI wrfsays wph crfI wrfsays
  vx ax-dx2
  vx cv crfOmega wcel vx wex wph wi crfI wrfsays
  vx cv crfOmega wcel vx wex crfI wrfsays wph crfI wrfsays wi
    crfOmega c0 wceq crfI wrfsays
    vx cv crfOmega wcel vx wex wph wi crfI wrfsays
    ax-dx1
      crfOmega c0 wceq vx cv crfOmega wcel vx wex wph wi wi crfI wrfsays
      crfOmega c0 wceq crfI wrfsays
        vx cv crfOmega wcel vx wex wph wi crfI wrfsays wi
      crfOmega c0 wceq vx cv crfOmega wcel vx wex wph wi wi crfI
        vx cv crfOmega wcel vx wex crfOmega c0 wceq wph
          vx cv crfOmega wcel vx wex crfOmega c0 wceq wn
            crfOmega c0 wceq wph wi
          crfOmega c0 wceq wn vx cv crfOmega wcel vx wex
            vx crfOmega neq0 biimpri
          crfOmega c0 wceq wph pm2.21
          syl
        com12
      ax-dxn
      crfOmega c0 wceq vx cv crfOmega wcel vx wex wph wi crfI ax-dxk
      ax-mp
    ax-mp
  vx cv crfOmega wcel vx wex wph crfI ax-dxk
  ax-mp
  ax-mp $.

$( ====================================================================== $)
$( A MODEL IN SET.MM: ( A rfsays ph ) read as ( A = rfI \/ ph )           $)
$( ====================================================================== $)

$( ~ ax-dxk under the reading. $)
dx-model-k $p |- ( ( A = rfI \/ ( ph -> ps ) )
                 -> ( ( A = rfI \/ ph ) -> ( A = rfI \/ ps ) ) ) $=
  cA crfI wceq wph wps pm2.76 $.

${
  dx-model-n.1 $e |- ph $.
  $( ~ ax-dxn under the reading. $)
  dx-model-n $p |- ( A = rfI \/ ph ) $=
    wph cA crfI wceq dx-model-n.1 olci $.
$}

$( Every axiom stated at the center, under the reading. $)
dx-model-at $p |- ( rfI = rfI \/ ph ) $=
  crfI crfI wceq wph crfI eqid orci $.
