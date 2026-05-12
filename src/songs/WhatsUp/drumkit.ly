hihat = \drummode {
  closedhihat8 closedhihat8 closedhihat8 closedhihat8
  closedhihat8 closedhihat8 closedhihat8 closedhihat8 |
}

ride = \drummode {
  ridecymbal8 ridecymbal8 ridecymbal8 ridecymbal8
  ridecymbal8 ridecymbal8 ridecymbal8 ridecymbal8 |
}

crashhihat = \drummode {
  \staffHighlight "lightpink"
  crashcymbal8\mp^"crash"
  \stopStaffHighlight
  closedhihat8 closedhihat8 closedhihat8
  closedhihat8 closedhihat8 closedhihat8 closedhihat8 |
}

crashride = \drummode {
  \staffHighlight "lightpink"
  crashcymbal8\mp^"crash"
  \stopStaffHighlight
  ridecymbal8 ridecymbal8 ridecymbal8
  ridecymbal8 ridecymbal8 ridecymbal8 ridecymbal8 |
}

hihatfill = \drummode {
  closedhihat8 closedhihat8 closedhihat8 closedhihat8 r2 |
}

ridefill = \drummode {
  ridecymbal8 ridecymbal8 ridecymbal8 ridecymbal8 r2 |
}

floorsnarefill = \drummode {
  {
    \staffHighlight "lightpink"
    { snare8 snare8 highfloortom8 lowfloortom8 }
    \stopStaffHighlight
  }
}

basscross = \drummode {
  {
    bassdrum8. bassdrum16 sidestick8 r16 bassdrum16
    bassdrum8. bassdrum16 sidestick8 r16 bassdrum16 |
  }
}

basscrossfill = \drummode {
  {
    bassdrum8. bassdrum16 sidestick8 r16 bassdrum16
    \floorsnarefill |
  }
}

basssnare = \drummode {
  {
    bassdrum8. bassdrum16 snare8 r16 bassdrum16
    bassdrum8. bassdrum16 snare8 r16 bassdrum16 |
  }
}

basssnarefill = \drummode {
  {
    bassdrum8. bassdrum16 snare8 r16 bassdrum16
    \floorsnarefill |
  }
}

intro_up = \drummode {
  {
    \repeat unfold 4 { r1 | }
    \repeat percent 4 { \hihat }
  } \section
}

intro_down = \drummode {
  {
    \repeat unfold 3 { r1 | } r2 \floorsnarefill |
    \repeat percent 4 { \basscross }
  } \section
}

verse_up = \drummode {
  {
    \crashhihat \repeat percent 7 { \hihat }
  } \section
}

verse_down = \drummode {
  {
    \basscross \repeat percent 7 { \basscross }
  } \section
}

pre_chorus_up = \drummode {
  {
    \repeat volta 2 {
      \crashhihat \repeat unfold 2 { \hihat }
    } \alternative { { \hihat } { \hihatfill} }
  } \section
}

pre_chorus_down = \drummode {
  {
    \repeat volta 2 {
      \repeat unfold 3 { \basscross }
    } \alternative { { \basscross } { \basscrossfill} }
  } \section
}

chorus_up = \drummode {
  {
    \repeat volta 2 {
      \crashride \repeat unfold 2 { \ride }
    } \alternative { { \ride } { \ridefill } }
  } \section
}

chorus_down = \drummode {
  {
    \repeat volta 2 {
      \repeat unfold 3 { \basssnare }
    } \alternative { { \basssnare} { \basssnarefill} }
  } \section
}

bridge_up = \drummode {
  {
    \repeat volta 2 { \crashhihat \repeat unfold 3 { \hihat } }
  } \section
}

bridge_down = \drummode {
  {
    \repeat volta 2 { \repeat unfold 4 { \basscross } }
  } \section
}

outro_up = \drummode {
  {
    \crashhihat \repeat unfold 2 { \hihat } \crashhihat
    \repeat unfold 4 { r1 | }
  } \bar "|."
}

outro_down = \drummode {
  {
    \repeat unfold 3 { \basscross } bassdrum4 r2. |
    \repeat unfold 4 { r1 | }
  } \bar "|."
}

up = \drummode {
  \sectionLabel "Intro" \intro_up \break
  \sectionLabel "Verse 1" \verse_up \break
  \sectionLabel "Pre Chorus" \pre_chorus_up \break
  \sectionLabel "Chorus" \chorus_up \break
  \sectionLabel "Bridge" \bridge_up
  \sectionLabel "Verse 2" \verse_up \break
  \sectionLabel "Pre Chorus" \pre_chorus_up \break
  \sectionLabel "Chorus" \chorus_up \break
  \sectionLabel "Final Chorus" \chorus_up \break
  \sectionLabel "Outro" \outro_up
}

down = \drummode {
  \sectionLabel "Intro" \intro_down \break
  \sectionLabel "Verse 1" \verse_down \break
  \sectionLabel "Pre Chorus" \pre_chorus_down \break
  \sectionLabel "Chorus" \chorus_down \break
  \sectionLabel "Bridge" \bridge_down
  \sectionLabel "Verse 2" \verse_down \break
  \sectionLabel "Pre Chorus" \pre_chorus_down \break
  \sectionLabel "Chorus" \chorus_down \break
  \sectionLabel "Final Chorus" \chorus_down \break
  \sectionLabel "Outro" \outro_down
}
