part_a = \relative {
  bf4 g'4 fs4 g4 | bf,4 g'4 fs4 g4 | r4 af4 af4 g4 | af1 | \break
  bf,4 af'4 g4 af4 | bf,4 af'4 g4 af4 | r4 bf4 bf4 a4 | af1 |
}

part_b = \relative {
  r4 c''4 b4 c4 | ef4 r4 ef,2~ | ef4 ef4 ef8 f8 g4 | bf1 | \break
  r4 bf4 a4 g4 | d'4 r4 d,2~ | d4 c'4 c8 bf8 a4 | g4 r4 r2 \section \break
}

part_c = \relative {
  r4 c''4 b4 c4 | d2 ef4. e8 | f4 ef4 d4 c8 c8 | bf4 ef4 ef,4 f4 | \break
  r4 g8 g8 fs4 g4 | r4 g8 g8 fs4 g4 | r4 bf4 f4 g4 | ef2. r4 \bar "|."
}

verse = \relative {
  bf'4 bf4 bf4( c8) r8 | af4 af4 af4( bf8) r8 | g4 g4 g8 af8 bf4 | ef,1 | \break
  f4 f4 f8 g8 af4 | g4 bf4 bf2 | a4 a4 a8 bf8 c4 | d2. bf8 c8 | \break
  d4 d4 d4( ef8) r8 | c4 c4 c4( d8) r8 | bf4 bf4 bf8 c8 d4 | d,2. ef8 e8 | \break
  f4 f4 f4( d'8) r8 | g,4 g4 g4( d'8) r8 | ef4 ef4 ef8 d8 c4 |
  bf4 r4 r2 \section \break
}

melody = {
  \key g \major
  \section
  \sectionLabel \markup \box "Chorus"
  \relative \part_a \part_b \part_a \part_c
  \section \break
  \sectionLabel \markup \box "Verse"
  \relative { \partial 4 g'8 af8 | }
  \verse
}
