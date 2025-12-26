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
      s^\markup {
        \column {
        \fill-line {
          \fontsize #1 \lower #8 \column {
            \concat { " " #recordingone }
            \concat { " " #recordingtwo }
          }
          \lower #8 \center-column {
            \fontsize #8
              \override #'(offset . 7)
              \override #'(thickness . 6)
              \underline \larger \larger #title
            \fontsize #1 \lower #2 #source
          }
          \fontsize #1 \lower #8 \column {
            \concat { #composer " " }
            \concat { " " " " }
          }
        }
        \fontsize #1 \concat { " " \note {4} #UP " = 128" }
      }
      }
      s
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

\header {
  title = \songtitle
  copyright = #frombook
  tagline = ##f
}

\include "melody.ly"
\include "chords.ly"

\score {
  <<
    \new ChordNames {
      % \set chordChanges = ##t
      \chord_music
    }
    \melody
  >>
}
