\include "../common.ly"

\header {
  title      = "Arpeggio Warmup"
  composer   = #f
  instrument = "Clarinet in B♭"
  tagline    = "Rey Abolofia -- 503.515.9787 -- purple4reina@gmail.com -- v1.0.0"
}

#(set-global-staff-size 18)
\paper {
  #(set-paper-size "letter")
  page-count = 1
}

\markup \vspace #1  % extra space after title

\score {
  {
    \omit Staff.TimeSignature
    \time 9/4
    \autoLineBreaksOff

    e8[\<^( g c' e' g' c'' g' e' c' g] e1\>)
    f8[\!\txtDown "sim." aes des' f' aes' des'' aes' f' des' aes] f1
    \break
    fis8[ a d' fis' a' d'' a' fis' d' a] fis1
    g8[ bes ees' g' bes' ees'' bes' g' ees' bes] g1
    \break
    gis8[ b e' gis' b' e'' b' gis' e' b] gis1
    a8[ c' f' a' c'' f'' c'' a' f' c'] a1
    \break
    bes8[ des' ges' bes' des'' ges'' des'' bes' ges' des'] bes1
    b8[ d' g' b' d'' g'' d'' b' g' d'] b1
    \break
    c'8[ ees' aes' c'' ees'' aes'' ees'' c'' aes' ees'] c'1
    cis'8[ e' a' cis'' e'' a'' e'' cis'' a' e'] cis'1
    \break
    d'8[ f' bes' d'' f'' bes'' f'' d'' bes' f'] d'1
    dis'8[ fis' b' dis'' fis'' b'' fis'' dis'' b' fis'] dis'1
    \break
    e'8[ g' c'' e'' g'' c''' g'' e'' c'' g'] e'1
    f'8[ aes' des'' f'' aes'' des''' aes'' f'' des'' aes'] f'1
    \break
    fis'8[ a' d'' fis'' a'' d''' a'' fis'' d'' a'] fis'1
    g'8[ bes' ees'' g'' bes'' ees''' bes'' g'' ees'' bes'] g'1
    \break
    gis'8[ b' e'' gis'' b'' e''' b'' gis'' e'' b'] gis'1
    a'8[ c'' f'' a'' c''' f''' c''' a'' f'' c''] a'1
    \break
    bes'8[ des'' ges'' bes'' des''' ges''' des''' bes'' ges'' des''] bes'1
    b'8[ d'' g'' b'' d''' g''' d''' b'' g'' d''] b'1
    \break
    c''8[ ees'' aes'' c''' ees''' aes''' ees''' c''' aes'' ees''] c''1
    cis''8[ e'' a'' cis''' e''' a''' e''' cis''' a'' e''] cis''1
    \break
    d''8[ f'' bes'' d''' f''' bes''' f''' d''' bes'' f''] d''1
    dis''8[ fis'' b'' dis''' fis''' b''' fis''' dis''' b'' fis''] dis''1
    \break
    e''8[ g'' c''' e''' g''' c'''' g''' e''' c''' g''] e''1
    f''8[ aes'' des''' f''' aes''' des'''' aes''' f''' des''' aes''] f''1
    \bar "|."
  }
  \layout {
    \context {
      \Score
      \remove Bar_number_engraver
      % same-length measures get the same width, whatever their accidentals
      \override SpacingSpanner.strict-note-spacing = ##t
      \override SpacingSpanner.uniform-stretching = ##t
    }
    \context {
      \Staff
      % more room after the mid-line barline, before the second pattern
      \override BarLine.extra-spacing-width = #'(0 . 2.2)
      \override Clef.extra-spacing-width = #'(0 . 2)
      \override Accidental.extra-spacing-width = #'(+inf.0 . -inf.0)
    }
  }
}

\version "2.25.12"  % necessary for upgrading to future LilyPond versions.
