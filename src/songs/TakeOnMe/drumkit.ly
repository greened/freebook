hihat = \drummode {
  closedhihat8 closedhihat8 closedhihat8 closedhihat8
  closedhihat8 closedhihat8 closedhihat8 closedhihat8 |
}

crashhihat = \drummode {
  \staffHighlight "lightpink"
  crashcymbal8\mp^"crash"
  \stopStaffHighlight
  closedhihat8 closedhihat8 closedhihat8
  closedhihat8 closedhihat8 closedhihat8 closedhihat8 |
}

hihatcrash = \drummode {
  closedhihat8 closedhihat8 closedhihat8 closedhihat8
  closedhihat8 closedhihat8 closedhihat8
  \staffHighlight "lightpink"
  crashcymbal8\mp^"crash"
  \stopStaffHighlight |
}

hihatfill = \drummode {
  closedhihat8 closedhihat8 closedhihat8 closedhihat8 r2 |
}

floorsnarefill = \drummode {
  {
    \staffHighlight "lightpink"
    { snare8 snare8 highfloortom8 lowfloortom8 }
    \stopStaffHighlight
  }
}

bassbasssnarebasesnaretwobeat = \drummode {
  bassdrum8 bassdrum8 snare8 r8 bassdrum4 snare4 |
  \repeat unfold 2 { bassdrum4 snare4 } |
}

basssnaretwobeat = \drummode {
  \repeat unfold 4 { bassdrum4 snare4 } |
}

basssnarebassbasssnaretwobeat = \drummode {
  \repeat unfold 2 { bassdrum4 snare4 } |
  bassdrum4 snare4 bassdrum8 bassdrum8 snare4 |
}

basssnarebassbasssnaresnaretwobeat = \drummode {
  \repeat unfold 2 { bassdrum4 snare4 }
  bassdrum4 snare4 bassdrum8 bassdrum8 snare8 snare8 |
}

halftime = \drummode {
  bassdrum8 bassdrum8 bassdrum8 r8 snare8 r8 r8 bassdrum8 |
  bassdrum8 bassdrum8 bassdrum8 r8 snare8 r8 r4 |
  bassdrum8 bassdrum8 bassdrum8 r8 snare8 bassdrum8 bassdrum8 r8 |
  r8 bassdrum8 snare8 bassdrum8 \floorsnarefill |
}

mainriff_basssnare_a = \drummode {
  bassdrum8 bassdrum8 snare8 bassdrum8 bassdrum8 r8 snare8 bassdrum8 |
}

mainriff_basssnare_b = \drummode {
  r8 bassdrum8 snare8 r8 bassdrum8 bassdrum8 snare8 r8 |
}

mainriff_basssnare_c = \drummode {
  r8 bassdrum8 snare8 r8 bassdrum8 r8 snare8 r8 |
}

mainriff_basssnare_d = \drummode {
  r8 bassdrum8 snare8 r8 snare8 snare8 bassdrum8 bassdrum8 |
}

verse_basssnare_a = \drummode {
  bassdrum8 bassdrum8 snare8 r8 bassdrum8 r8 snare8 bassdrum8 |
}

verse_basssnare_b = \drummode {
  r8 bassdrum8 snare8 bassdrum8 bassdrum8 r8 snare8 r8 |
}

verse_basssnare_c = \drummode {
  bassdrum8 bassdrum8 snare8 r8 r8 r8 snare8 bassdrum8 |
}

verse_basssnare_d = \drummode {
  r8 bassdrum8 snare8 bassdrum8 bassdrum8 r8 snare8 bassdrum8 |
}

verse_basssnare_e = \drummode {
  bassdrum8 bassdrum8 snare8 r8 r8 bassdrum8 snare8 bassdrum8 |
}

verse_basssnare_f = \drummode {
  r8 bassdrum8 snare8 bassdrum8 \floorsnarefill |
}

intro_up = \drummode {
  {
    \repeat percent 5 { \hihat \hihat }
    \repeat unfold 2 { \hihat }
  } \section
}

intro_down = \drummode {
  {
    \repeat percent 5 { \basssnarebassbasssnaretwobeat }
    \basssnarebassbasssnaresnaretwobeat
  } \section
}

main_riff_up = \drummode {
  {
    \repeat volta 2 { \hihat \hihat \hihat \hihat }
    \crashhihat \hihat \crashhihat \hihat
  } \section
}

main_riff_down = \drummode {
  {
    \repeat volta 2 {
      \mainriff_basssnare_a \mainriff_basssnare_b
      \mainriff_basssnare_a  \mainriff_basssnare_c
    }
    \mainriff_basssnare_a \mainriff_basssnare_b
    \mainriff_basssnare_a \mainriff_basssnare_d
  } \section
}

verse_up = \drummode {
  {
    \crashhihat \repeat unfold 9 { \hihat } \hihatcrash \hihatfill
  } \section
}

verse_down = \drummode {
  {
    \verse_basssnare_a \verse_basssnare_b
    \verse_basssnare_a%{\verse_basssnare_c%} \verse_basssnare_d
    \verse_basssnare_a%{\verse_basssnare_c%} \verse_basssnare_b
    \verse_basssnare_a%{\verse_basssnare_c%} \verse_basssnare_d
    \verse_basssnare_a%{\verse_basssnare_c%} \verse_basssnare_b
    \verse_basssnare_e \verse_basssnare_f
  } \section
}

chorus_up = \drummode {
  {
    \repeat percent 2 { \hihat \hihat \hihat \hihat }
    \hihat \hihat \hihatcrash \hihatfill
    \repeat unfold 4 { \hihat }
  } \section
}

chorus_down = \drummode {
  {
    \repeat percent 2 {
      \bassbasssnarebasesnaretwobeat \basssnaretwobeat
    }
    \halftime
    \bassbasssnarebasesnaretwobeat
    \repeat unfold 2 {
      \repeat unfold 2 {
        bassdrum8 bassdrum8 snare8 r8
      } |
    }
  } \section
}

interlude_up = \drummode {
  {
    \repeat percent 5 { \hihat \hihat }
    \hihat \hihat
    \repeat unfold 3 {
      r4 closedhihat8 closedhihat8 closedhihat8 closedhihat8 closedhihat4 |
    }
    r4 closedhihat8 closedhihat8 r2 |
  } \section
}

interlude_down = \drummode {
  {
    \repeat percent 5 { \basssnarebassbasssnaretwobeat }
    bassdrum4 snare4 bassdrum4 snare8 bassdrum8 |
    bassdrum8 bassdrum8 snare4 bassdrum4 snare4 |
    r1 | r1 | r1 | r2 \floorsnarefill |
  } \section
}

final_chorus_up = \drummode {
  {
    \crashhihat \repeat unfold 9 { \hihat } \hihatcrash \hihatfill
  } \section
}

final_chorus_down = \drummode {
  {
    \repeat unfold 2 {
      \bassbasssnarebasesnaretwobeat \basssnaretwobeat
    }
    \halftime
  } \section
}

outro_up = \drummode {
  {
    \repeat percent 8 { \hihat \hihat \hihat \hihat }
  } \bar "|."
}

outro_down = \drummode {
  {
    \repeat percent 8 { \bassbasssnarebasesnaretwobeat \basssnaretwobeat }
  } \bar "|."
}

up = \drummode {
  \sectionLabel "Intro"\intro_up \break
  \sectionLabel "Main Riff" \main_riff_up \pageBreak
  \repeat volta 2 {
    \sectionLabel "Verse" \verse_up \sectionLabel "Chorus" \chorus_up
  } \break
  \sectionLabel "Interlude" \interlude_up \break
  \sectionLabel "Main Riff" \main_riff_up
  \sectionLabel "Verse 3" \verse_up
  \sectionLabel "Final Chorus" \final_chorus_up
  \sectionLabel "Outro" \outro_up
}

down = \drummode {
  \sectionLabel "Intro" \intro_down \break
  \sectionLabel "Main Riff" \main_riff_down \pageBreak
  \repeat volta 2 {
    \sectionLabel "Verse" \verse_down \sectionLabel "Chorus" \chorus_down
  } \break
  \sectionLabel "Interlude" \interlude_down \break
  \sectionLabel "Main Riff" \main_riff_down
  \sectionLabel "Verse 3" \verse_down
  \sectionLabel "Final Chorus" \final_chorus_down
  \sectionLabel "Outro" \outro_down
}
