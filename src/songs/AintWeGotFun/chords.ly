chorus_chords = \chordmode {
  ef1 | ef1 | bf1:7 | bf1:7 |
  bf1:7 | bf1:7 | ef1 | ef1 |
  af1 | af2. b4:7 | ef1 | ef1 |
  g1:m | d2:7 d2:dim | d1:7 | g4:m f4:m bf2:aug \section \break
  ef1 | ef1 | bf1:7 | bf1:7 |
  bf1:7 | bf1:7 | ef1 | ef1 |
  af1 | g2 c2:m | f4:m af4 d4:7 ef4:dim | ef2 c4:m af4:m6 |
  ef1 | f1:9 | bf1:7 | ef1 \bar "|."
}

verse_chords = \chordmode {
  ef4 bf4 bf4:dim c4:7 | f4:m af4:m bf2:7 | ef1 | ef1 |
  bf1:7 | ef1 | d1:7 | g1:m |
  g2.:m ef4 | d1:7 | g1:m | g1:m |
  bf4 d2:m g4:m7 | g2:m c4:m g4:7 | c4:m c4:m7 f2:7 |
  bf4 bf4:dim f4:m bf4:aug \section \break
}

chord_music = {
  \key ef \major
 \chorus_chords
 \chordmode { \partial 4 bf4:7 | }
  \verse_chords
}
