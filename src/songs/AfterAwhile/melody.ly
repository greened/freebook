part_a = \relative {
  f'8 af8 f8 af8 ff8 af4 r8 | ef8  af8 ef8 af8 d,8 af'4. |
  r8 b,8 c8 e8 f8 g8 af4 | c4~ \tuplet 3/2 {c8 bf8 af8} g4. r8 | \break
}

part_b = \relative {
  f'8 g8 ef8 f8~ f8  f4 r8 |
}

part_c = \relative {
  r8 f'4 f8~ f8 f4 ef8 |
}

part_d = \relative {
  r4 af'8 af8~ af8 af4. |
}

part_e = \relative {
  r4 f'8 f8~ f8 f4 ef8 |
}

part_f = \relative {
  af'4 ef8 e8 f8 af4 f8 | c2 r2 \section \break
}

bridge = \relative {
  \repeat unfold 3 {g'8 c8 g8 fs8 g8 b4. |} g8 af4 a8~ a4 r4 | \break
  r4 bf 4 bf 2 | af8 bf8 af8 g8~ g4 f4 |
  r4 ef'8 ef8 ef4 d4 | df8 ef8 df4 c4 bf4 \section \break
}

ending = \relative {
  r4 b'8 c8~ c8 b8 c4 | af1~ | af2. r4 \bar "|."
}

melody = {
  \key af \major
  \part_a \part_b \part_c \part_b \part_d \break
  \part_a \part_b \part_e \part_f
  \bridge
  \part_a \part_b \ending
}
