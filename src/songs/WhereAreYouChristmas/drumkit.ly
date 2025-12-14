hihat = \drummode {
  closedhihat4 closedhihat8 closedhihat8 closedhihat4 closedhihat8 closedhihat8
}

crashhihat = \drummode {
  \staffHighlight "lightpink"
  crashcymbal4\mp^"crash"
  \stopStaffHighlight
  closedhihat8 closedhihat8
  closedhihat4 closedhihat8 closedhihat8
}

ridehihat = \drummode {
  ridecymbal4 closedhihat8 closedhihat8
  closedhihat4 closedhihat8 closedhihat8
}

basscross = \drummode { bassdrum4 r4 sidestick4 bassdrum4 }
basssnare = \drummode { bassdrum4 r4 snare4 bassdrum4 }

floorsnarefill = \drummode {
  <<
    {
      \staffHighlight "lightpink"
      \tuplet 3/2 { snare4\cresc snare4 snare4 }
      \stopStaffHighlight
      \tuplet 3/2 { snare4 snare4 snare4\! }
    }
    {
      \staffHighlight "lightpink"
      \tuplet 3/2 {
        highfloortom4\cresc-"fl. tom" highfloortom4 highfloortom4
      }
      \stopStaffHighlight
      \tuplet 3/2 {
        highfloortom4 highfloortom4 highfloortom4\!
      }
    }
  >>
}

up = \drummode {
  \compressMMRests {
    R1*32
  }
  {
    \staffHighlight "lightpink"
    ridecymbal4\p^"ride"
    \stopStaffHighlight
    r4 r2 | r1 |
    \staffHighlight "lightpink"
    ridecymbal4^"ride"
    \stopStaffHighlight
    r4 r2 |
    r2
    \staffHighlight "lightpink"
    ridecymbal2:32~^"ride roll" |
    \stopStaffHighlight
  }
  { \ridehihat | }
  \repeat unfold 17 { \hihat | }
  { \crashhihat | }
  \repeat unfold 14 { \hihat | }
  { r1 | }
  { \crashhihat | }
  \repeat unfold 6 { \hihat | }
  { r1 | }
  { \crashhihat | }
  \repeat unfold 5 { \hihat | }
  {
    \staffHighlight "lightpink"
    crashcymbal4^"crash"
    \stopStaffHighlight
    r4 r2 |
  }
  \compressMMRests {
    R1*10
  }
}

down = \drummode {
  \compressMMRests {
    R1*32
  }
  { r1 | r1 | r1 | r1 | }
  \repeat unfold 19 { \basscross | }
  { \basssnare | }
  \repeat unfold 13 { \basssnare | }
  { \floorsnarefill | }
  { \basssnare | }
  \repeat unfold 6 { \basssnare | }
  { \floorsnarefill | }
  { \basssnare | }
  \repeat unfold 5 { \basssnare | }
  { bassdrum4 r4 r2 | }
  \compressMMRests {
    R1*10
  }
}
