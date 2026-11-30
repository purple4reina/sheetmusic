\version "2.25.12"

\header { tagline = ##f }

\paper {
  indent = 0
  ragged-right = ##f
  ragged-last = ##f
  ragged-bottom = ##f
  ragged-last-bottom = ##f
  print-page-number = ##f
}

\layout {
  \context {
    \Score
    \remove Bar_number_engraver
  }
  \context {
    \Staff
    \remove Clef_engraver
    \remove Time_signature_engraver
    \omit BarLine
  }
}

\score {
  { \repeat unfold 14 { s1 \break } }
}
