part_a_chords = \chordmode {
  f2:m f2:m/gs | f2:m/g f2:dim7 | f1:m | bf2:7/f bf2:7 |
}

part_b_chords = \chordmode {
  af2 af4/c b4:dim7 |
}

part_c_chords = \chordmode {
  ef2:7/bf ef2:7 |
}

part_d_chords = \chordmode {
  ef2:7/bf ef4:7 c4:7/e |
}

part_e_chords = {
  \part_c_chords
}

part_f_chords = \chordmode {
  af2 df2 af2 g2:7 \section \break
}

bridge_chords = \chordmode {
  \repeat unfold 3 { c2:m g2:7/d | } c4:m c4:m/e f4:7 fs4:dim7 |
  ef4/g ef2 c4:7/e | bf4:7/f bf4:7/af bf4:7/g bf4:7/f |
  ef1:7 | ef2:7 c2:7 \section \break
}

ending_chords = {
  \part_c_chords \chordmode { af2 ef2:7 | af1 \bar "|." }
}

chord_music = {
  \key af \major
  \part_a_chords \part_b_chords \part_c_chords \part_b_chords \part_d_chords
  \part_a_chords \part_b_chords \part_e_chords \part_f_chords
  \bridge_chords
  \part_a_chords \part_b_chords \ending_chords
}
