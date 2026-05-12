intro = {
  \relative {
    r4 fs'4\p( e4 fs4 | a1 | g1 | a1) |
  }
}

phraseone = {
  \relative {
    r4 fs'4\mp e4 fs4 | e2 a2 | r4 a g fs | e2 cs2 |
    r4 fs4 e4 fs4 | e2 a2 | d,2.~( \tuplet 3/2 {d8 cs8 d8 } | e1) |
  }
}

phrasetwo = {
  \relative {
    r4 fs'4 e4 fs4 | e2 a2 | r4 a g fs | e2 cs2 |
    r4 fs4 e4 fs4 | e2 a4. a8 | d,2.~( \tuplet 3/2 {d8 cs8 d8 } | e1) |
  }
}

phrasethree = {
  \relative {
    r4 d'4\mp d'4 d4 | d2 b8( a4.) | r4 d,4 b'4 b4 |
    a2 d,2 | r4 b4 g'4 g4 | fs16( e16 d8) d2 r4 |
    e2~\dim( e8 d8 fs8 e8~ | e4. cs8) cs4 r4\! | e8\p( d4.~ d2) |
  }
}

phrasefour = {
  \relative {
    \tuplet 3/2 { d'4\cresc( e4 fs4\! } e'8 d4.) | r4 fs,2 g8 fs8 |
    e8( d4.) r4 b8 d8 | fs16( e16 d4.~ d2) | e1 |
    r4 fs'2\mf g8 fs8 | e8( d4.) r4 b8 d8 | d1 | r1 |
    r2 fs,8 g4 fs8 | e8( d4.) r4 cs8 d8 | e4. fs8~ fs4 e8 e8( |
    d2.) r4 | b4 cs4  d4 e4 | fs4 e4 a4. g8 |
    fs8( e4.~ e2) |
  }
}

phrasefive = {
  \relative {
    r4 g'4\f f4 g4 f2 c'8(bf4.) | r4 bf4 af4 g4 | f2 bf,2 |
    r4 g'4 f4 g4 | f2 bf2 | bf2~( bf8 g8 af8 bf8~ | bf2) c2 |
  }
}

phrasesix = {
  \relative {
    r4 a'4 g4 a4 | g2 d'8( c4.) | r4 c bf4 a4 | g2 c,2 |
    r4 a'4 g4 a4 | g2 c2 | c2~( c8\dim a8 bf8 d8\! | c4.-"rit." a8) a4\mp r4 |
    d8( c4.~ c2~ | c1~ | c1~ | c2) r2 | r2\dim \tuplet 3/2 { a4 g4 f4\! } |
    g4 c2-"rit." r8 f,8 | f1 | r2 r4 g4( | a1) \bar "|."
  }
}

song = {
  r1 | r1 | r1 | r1 |
  \intro
  \phraseone
  \phrasetwo
  \phrasethree
  r1 | r1 | r1 |
  \phraseone \phrasethree \phrasefour
  r1 \bar "||"
  \key ef \major
  \phrasefive
  \key f \major
  \phrasesix
}

lyr = \lyricmode {
  Oo __
  Where are you, Christ -- mas? Why can't I find you?
  Why have you gone a -- way? __
  Where is the laugh -- ter you used to bring me?
  Why can't I hear mus -- ic play? __
  My world is chang -- ing. __ I'm re -- ar -- rang -- ing.
  Does that mean Christ -- mas chang -- es too? __
  Where are you, Christ -- mas? Do you re -- mem -- ber
  the one you used to know? __
  I'm not the same one. __ See what the time's done.
  Is that why you __ have let __ me go? __
  Oh, __ Christ -- mas is here, __ ev -- ry -- where. __
  Oh, Christ -- mas is here __ if you care.
  If there is love __ in your heart and __ your mind, __
  you will feel like Christ -- mas all the time. __
  I feel you, Christ -- mas, __ I know I found you.
  You nev -- er fade a -- way. __
  Oh, the joy of Christ -- mas __ stays here in -- side us,
  fills each and ev -- ry heart __ with love. __
  Where are you Christ -- mas? with love. Oo __
}
