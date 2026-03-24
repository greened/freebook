part_a = \relative {
  e'2. d8 ds8 | e8 c'8 e,8 es8 fs8 d'8 \tuplet 3/2 { b8 fs8 e8~ } |
  e2. d8 ds8 | e8 c'8 e,8 es8 fs8 d'8 \tuplet 3/2 { b8 bf8 a8~ } | \break
  a2. b8 bf8 | a2. b8 bf8 | a8 b8 \tuplet 3/2 { g8 a8 fs8~ } fs4. e8 |
  fs8 g8 \tuplet 3/2 { gs8 a8 d,8~ } d4 d8 ds8 | \break
}

part_b = \relative {
  e'2. d8 ds8 | e8 c'8 e,8 es8 fs8 d'8 \tuplet 3/2 { b8 fs8 e8~ } |
  e2. d8 ds8 | e8 c'8 e,8 es8 fs8 d'8 \tuplet 3/2 { b8 bf8 a8~ } | \break
  a2. b8 bf8 | a2. b8 bf8 | a8 g8 \tuplet 3/2 { e8 g8 b8~ } b4 b4 |
  g2 fs2 \section \break
}

bridge = \relative {
  r8 d''8 cs8 d8 cs8 b4. | r8 d8 cs8 d8 cs8 b4. |
  r8 d8 cs8 d8 cs8 bf4 fs8~ | fs2 g2 | \break
  a2 b2 | d2 e2 | d8 d8 cs8 d8 c4. d8 | b4 bf8 a8~ a4 d,8 ds8 \section \break
}

part_c = \relative {
  e'2. d8 ds8 | e8 c'8 e,8 es8 fs8 d'8 \tuplet 3/2 { b8 fs8 e8~ } |
  e2. d8 ds8 | e8 c'8 e,8 es8 fs8 d'8 \tuplet 3/2 { b8 bf8 a8~ } | \break
  a2. b8 bf8 | a2. b8 bf8 | a8 g8 \tuplet 3/2 { e8 g8 b8~ } b4 b4 |
  g2. r4 \section \break
}

verse = \relative {
  b'4 c4 cs4 d4 | b1 | \tuplet 3/2 { e,8 f8 fs8 } g8 e8 g8 g4 g8~ | g1 | \break
  b4 c4 cs4 d4 | b1 | \tuplet 3/2 { fs8 g8 gs8 } a8 fs8 a8 a4 a8~ |
  a2. d,8 ds8 \section \break
}

melody = {
  \key g \major
  \section
  \sectionLabel \markup \box "Chorus"
  \relative { \partial 4 d'8 ds8 | }
  \part_a \part_b \bridge \part_c
  \section \break
  \sectionLabel \markup \box "Verse"
  \verse
}
