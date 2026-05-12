hihat = \drummode {
  closedhihat8 closedhihat8 closedhihat8 closedhihat8
  closedhihat8 closedhihat8 closedhihat8 closedhihat8 |
}

hihattag = \drummode {
  closedhihat8 closedhihat8 closedhihat8 closedhihat8
  closedhihat8 closedhihat8 closedhihat8 r8 |
}

crashhihat = \drummode {
  \staffHighlight "lightpink"
  crashcymbal8\mp^"crash"
  \stopStaffHighlight
  closedhihat8 closedhihat8 closedhihat8
  closedhihat8 closedhihat8 closedhihat8 closedhihat8 |
}

hihatfill = \drummode {
  closedhihat8 closedhihat8 closedhihat8 closedhihat8 r2 |
}

hihatrest = \drummode {
  closedhihat8 closedhihat8 closedhihat8 closedhihat8
  closedhihat8 closedhihat8 closedhihat8 r8 |
}

hihatrestrest = \drummode {
  closedhihat8 closedhihat8 closedhihat8 closedhihat8
  closedhihat8 closedhihat8 r4 |
}

floorsnarefill = \drummode {
  {
    \staffHighlight "lightpink"
    { snare8 snare8 highfloortom8 lowfloortom8 }
    \stopStaffHighlight
  }
}

basssnaretwobeat = \drummode {
  {
    bassdrum4 snare4 bassdrum4 snare4 |
  }
}

basssnaresnaretwobeat = \drummode {
  {
    bassdrum4 snare8. snare16 bassdrum4 snare4 |
  }
}

basssnarebassbasssnaretwobeat = \drummode {
  {
    bassdrum4 snare8. snare16 bassdrum4 snare4 |
  }
}

basssnaresnarefill = \drummode {
  {
    bassdrum4 snare8. snare16 \floorsnarefill |
  }
}

basssnarebasssnareswing = \drummode {
  {
    bassdrum4 snare4 bassdrum4 snare8. snare16 |
  }
}

basssnaredoubleswing = \drummode {
  {
    bassdrum4 snare8. snare16 bassdrum4 snare8. snare16 |
  }
}

basssnaretag = \drummode {
  {
    bassdrum4 snare4 bassdrum4 snare8 snare16 snare16 |
  }
}

basssnaresnaretag = \drummode {
  {
    bassdrum4 snare8. snare16 bassdrum4 snare8 snare16 snare16 |
  }
}

intro_up = \drummode {
  {
    \repeat unfold 7 { \hihat } \hihatfill
    \crashhihat \repeat unfold 3 { \hihat }
    \crashhihat \repeat unfold 2 { \hihat } \hihatfill
  } \section
}

intro_down = \drummode {
  {
    \repeat unfold 7 { r1 | } r2 snare4. snare16 snare16 |
    \repeat unfold 3 { \basssnaretwobeat } \basssnaresnaretwobeat
    \repeat unfold 3 { \basssnaretwobeat } \basssnaresnarefill
  } \section
}

verse_up = \drummode {
  {
    \crashhihat \repeat unfold 5 { \hihat } \crashhihat \hihattag
  } \section
}

verse_down = \drummode {
  {
    \repeat unfold 7 { \basssnaretwobeat } \basssnaresnaretag
  } \section
}

pre_chorus_up = \drummode {
  {
    \crashhihat \repeat unfold 3 { \hihat } \crashhihat \hihatfill
  } \section
}

pre_chorus_down = \drummode {
  {
    \repeat unfold 2 { \basssnaretwobeat \basssnarebassbasssnaretwobeat }
    bassdrum4 snare4 bassdrum4 snare8. snare16 | \basssnaresnarefill
  } \section
}

chorus_up = \drummode {
  {
    \crashhihat \repeat unfold 2 { \hihat } \hihatrest
    \crashhihat \repeat unfold 2 { \hihat } \hihatfill
  } \section
}

chorus_down = \drummode {
  {
    \repeat unfold 3 { \basssnaretwobeat } \basssnaretag
    \repeat unfold 2 { \basssnaretwobeat } \basssnarebasssnareswing
    \basssnaresnarefill
  } \section
}

post_chorus_up = \drummode {
  {
    \crashhihat \hihatrest \crashhihat \hihat
    \crashhihat \hihat
  } \section
}

post_chorus_down = \drummode {
  {
    \basssnaretwobeat \basssnaresnaretag
    \basssnaretwobeat \basssnarebasssnareswing
    \basssnaretwobeat \basssnaredoubleswing
  } \section
}

solo_up = \drummode {
  {
    \crashhihat \repeat unfold 4 { \hihat } \hihatfill
    \crashhihat \hihat \hihat \hihatrest
    \crashhihat \hihat \hihat \hihat
  } \section
}

solo_down = \drummode {
  {
    \repeat unfold 3 { \basssnaretwobeat } \basssnaredoubleswing
    \basssnarebasssnareswing \basssnaresnarefill
    \repeat unfold 3 { \basssnaretwobeat } \basssnaresnaretag
    \basssnaretwobeat \basssnarebasssnareswing
    \basssnaretwobeat \basssnaredoubleswing
  } \section
}

bridge_up = \drummode {
  {
    \crashhihat \repeat unfold 4 { \hihat } \hihatfill
  } \section
}

bridge_down = \drummode {
  {
    bassdrum4 snare4 r2 | bassdrum4 snare8 bassdrum8 bassdrum4 r4 |
    r4 snare8 bassdrum8 bassdrum4 r4 | bassdrum4 snare8 bassdrum8 bassdrum4 r4 |
    bassdrum4 snare8 bassdrum8 bassdrum4 snare4 | bassdrum4 bassdrum4 r2 |
  } \section
}

coda_up = \drummode {
  {
    crashcymbal8 r4 r2. |
    r2 hihat8 hihat8 hihat16 hihat16 |
    hihat4 r2. | \repeat unfold 6 { r1 | }
  } \bar "|."
}

coda_down = \drummode {
  {
    bassdrum4 sidestick4 sidestick4 sidestick4 | snare4 snare4 r2 |
    \repeat unfold 7 { r1 | }
  } \bar "|."
}

up = \drummode {
  \sectionLabel "Intro" \intro_up
  \repeat volta 2 {
    \sectionLabel "Verse" \verse_up
    \sectionLabel "Pre Chorus" \pre_chorus_up
    \sectionLabel "Chorus" \chorus_up
  }
  \sectionLabel "Post Chorus" \post_chorus_up \sectionLabel "Solo" \solo_up
  \sectionLabel "Bridge" \bridge_up \sectionLabel "Chorus" \chorus_up
  \sectionLabel "Post Chorus" \post_chorus_up \sectionLabel "Coda" \coda_up
}

down = \drummode {
  \sectionLabel "Intro" \intro_down
  \repeat volta 2 {
    \sectionLabel "Verse" \verse_down
    \sectionLabel "Pre Chorus" \pre_chorus_down
    \sectionLabel "Chorus" \chorus_down
  }
  \sectionLabel "Post Chorus" \post_chorus_down \sectionLabel "Solo" \solo_down
  \sectionLabel "Bridge" \bridge_down \sectionLabel "Chorus" \chorus_down
  \sectionLabel "Post Chorus" \post_chorus_down \sectionLabel "Coda" \coda_down
}
