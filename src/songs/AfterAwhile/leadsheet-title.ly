title = #"After Awhile"
source = #"Transcribed from Goodman recording"
composer = #"Bud Freeman & Benny Goodman"
recordingone = #"Benny Goodman's Boys 1929"
recordingtwo = #"Bud Freeman's Chicagoans 1940"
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
            \concat { " " #recordingtwo }
          }
          \raise #5 \center-column {
            \fontsize #8
              \override #'(offset . 7)
              \override #'(thickness . 6)
              \underline \larger \larger #title
            \fontsize #1 \lower #2 #source
          }
          \fontsize #1 \raise #5 \column {
            \concat { #composer " " }
            \concat { " " " " }
          }
        }
        \fontsize #1 \fill-line {
          \line {
            \concat {
              " " \note {4} #UP " = 128"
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
