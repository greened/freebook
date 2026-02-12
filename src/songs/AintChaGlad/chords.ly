part_a_chords = \chordmode {
  g2:6 af2:dim | a2:m d2:7 | e2:m af2:dim | a2:m d2:7 |
  g2:9 g2:aug | c2:6 b2:7 | a2 a2:6 | d1:7 |
}

part_b_chords = \chordmode {
  g2:6 af2:dim | a2:m d2:7 | g2:6 af2:dim | a2:m d2:7 |
  g2:9 g2:aug | c2:6 b2:7 | a2:7 d2:9 | g2 fs2:aug \section \break
}

bridge_chords = \chordmode {
  b1:min | g1:7 | gf1:7 | b2:m g2:m6 |
  d2 d2:dim | e2:m7 a2:7 | d2:7 c2 | d1:7 \section \break
}

part_c_chords = \chordmode {
  g2:6 af2:dim | a2:m d2:7 | g2:6 af2:dim | a2:m d2:7 |
  g2:9 g2:aug | c2:6 b2:7 | a2:7 d2:9 | g2 d2:7 \bar "|."
}

verse_chords = \chordmode {
  g2:9 f2:aug9 | e1:7 | c1:9 | g1:6 |
  g2:9 f2:aug9 | e1:7 | d2 a2:aug | a2:m6 d2:7 \section \break
}

chord_music = {
  \key g \major
  \chordmode { \partial 4 d4:7 | }
  \part_a_chords \part_b_chords \bridge_chords \part_c_chords \verse_chords
}
