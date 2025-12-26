#(set-global-staff-size 18)

%\include "jazzchords.ily"
\include "lilyjazz.ily"
\include "jazzextras.ily"

\language "english"

\paper {
  #(set-paper-size "letter")
  indent = 2\mm
  between-system-space = 2.5\cm
  between-system-padding = #0
  % set to ##t if your score is less than one page:
  ragged-last-bottom = ##t
  ragged-bottom = ##f
  markup-system-spacing = #'((basic-distance . 23)
                             (minimum-distance . 8)
                             (padding . 1))
}
