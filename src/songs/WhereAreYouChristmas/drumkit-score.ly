\version "2.24.4"

\include "common/language.ly"

\paper {
  #(set-paper-size "letter")
  top-margin = 0.25\in
  bottom-margin = 0.5\in
  left-margin = 0.5\in
}

\header {
  title = "Where Are You, Christmas?"
  composer = "Will Jennings, James Horner and Mariah Carey"
}

\include "drumkit.ly"

\score {
  \new DrumStaff
  \with {
    instrumentName = "Drum Kit "
    shortInstrumentName = "Drm. "
  }
  {
    \tempo "Gently" 4 = 110
    \time 4/4
    <<
      \new DrumVoice { \voiceOne \up }
      \new DrumVoice { \voiceTwo \down }
    >>
  }
  \layout {
    \context {
      \Score
      \override NoteHead.extra-spacing-width = #'(-2.2 . 2.2)
    }
  }
}
