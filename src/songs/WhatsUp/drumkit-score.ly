\version "2.24.4"

\include "common/language.ly"

\paper {
  #(set-paper-size "letter")
  top-margin = 0.25\in
  bottom-margin = 0.5\in
  left-margin = 0.5\in
}

\header {
  title = "What's Up"
  composer = "Linda Perry"
}

\include "drumkit.ly"

\score {
  \new DrumStaff
  \with {
    instrumentName = "Drum Kit "
    shortInstrumentName = "Drm. "
  }
  {
    \tempo 4 = 65
    \time 4/4
    <<
      \new DrumVoice { \voiceOne \up }
      \new DrumVoice { \voiceTwo \down }
    >>
  }
  \layout {
    \context {
      \Score
      \override NoteHead.extra-spacing-width = #'(-1.8 . 1.8)
    }
  }
}
