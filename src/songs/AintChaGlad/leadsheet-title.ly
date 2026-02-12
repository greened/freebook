title = #"Ain't-Cha Glad"
composer = #"Fats Waller, 1933"
recordingone = #"J. Teagarden '33"
meter = #" (Med. Swing)"
frombook = #"David W. Littlefield book D - 20s - 30s"

songtitle = \markup {
  \score {
    {
      \override TextScript.extra-offset = #'(0 . -12)
      s2
      s2^\markup {
        \column {
        \fill-line {
          \fontsize #1 \raise #5 \column {
            \concat { " " #recordingone }
          }
          \raise #5 \center-column {
            \fontsize #8
              \override #'(offset . 7)
              \override #'(thickness . 6)
              \underline \larger \larger #title
          }
          \fontsize #1 \raise #5 \column {
            \concat { #composer " " }
            \concat { " " " " }
          }
        }
        \fontsize #1 \fill-line {
          \line {
            \concat {
              " " \note {4} #UP " = 140"
            }
          }
          \line {
            \concat {
              \instrument "  "
            }
          }
        }
      }
      }
      s1
    }
    \layout {
      \context {
        \Score
        \omit BarNumber
      }
      \omit Staff.Clef
      \omit Staff.TimeSignature
      \omit Staff.KeySignature
      ragged-right = ##f
    }
  }
}
