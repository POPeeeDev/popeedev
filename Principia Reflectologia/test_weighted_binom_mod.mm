$[ set.mm $]

${
  $d k N x F $.  $d k N x G $.  $d k N x H $.  $d k N x W $.

  binommodexprlem $p |- ( ( ( ( F ` W ) x. ( 1 - ( H ` W ) ) ) e. CC
      /\ ( ( G ` W ) x. ( H ` W ) ) e. CC /\ N e. NN0 )
      -> ( ( ( ( F ` W ) x. ( 1 - ( H ` W ) ) ) +
            ( ( G ` W ) x. ( H ` W ) ) ) ^ N )
         = sum_ k e. ( 0 ... N )
           ( ( N _C k ) x.
             ( ( ( ( F ` W ) x. ( 1 - ( H ` W ) ) ) ^ ( N - k ) )
               x. ( ( ( G ` W ) x. ( H ` W ) ) ^ k ) ) ) ) $=
    ( cfv c1 cmin co cmul binom ) FBGHFDGZIJKJFCGMKJAEL $.

$}

${
  $d k N x F $.  $d k N x G $.  $d k N x H $.  $d k N x M $.  $d k N x T $.
  $d k N x W $.

  binommodexpr.1 $e |- ( ( F ` W ) x. ( 1 - ( H ` W ) ) ) e. CC $.
  binommodexpr.2 $e |- ( ( G ` W ) x. ( H ` W ) ) e. CC $.
  binommodexpr.3 $e |- N e. NN0 $.
  binommodexpr.4 $e |- ( T ` W ) =
    ( ( ( ( ( F ` W ) x. ( 1 - ( H ` W ) ) ) + ( ( G ` W ) x. ( H ` W ) ) )
        ^ N ) mod M ) $.

  binommodexpr $p |- ( T ` W ) = ( sum_ k e. ( 0 ... N )
      ( ( N _C k ) x.
        ( ( ( ( F ` W ) x. ( 1 - ( H ` W ) ) ) ^ ( N - k ) )
          x. ( ( ( G ` W ) x. ( H ` W ) ) ^ k ) ) )
      mod M ) $=
    ( cfv cmin co cmul cexp cmo cc wcel c1 caddc cc0 cfz cv cbc binommodexprlem
    csu cn0 wceq mp3an oveq1i eqtri ) HAMHCMUAHEMZNOPOZHDMUNPOZUBOGQOZFROUCGUDO
    GBUEZUFOUOGURNOQOUPURQOPOPOBUHZFROLUQUSFRUOSTUPSTGUITUQUSUJIJKBCDEGHUGUKULU
    M $.
$}
