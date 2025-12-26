\score {
  \header {
    piece = \songtitle
    copyright = #frombook
  }
  <<
    \new ChordNames {
      % \set chordChanges = ##t
      \chord_music
    }
    \melody
  >>
}
