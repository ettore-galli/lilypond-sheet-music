\version "2.24.0"

\header {
  title = "Etude 76"
  composer = "Jean Sibelius"
  tagline = ##f
}

\paper {
  line-width = 170\mm
  indent = 0\mm
}

global = {
  \key c \major
  \time 4/4
  % \tempo "Slowly" 4 = 72
}

violin = {
  \global
  \clef treble

  \repeat volta 2 {
    %         %         %         %         %         %         %         %         %         %
    e''8      a'8       a'8       e''8      e''8      a'8       a'8       e''8      |
    e''8      a'8       b'8       c''8      d''8      c''8      b'8       e'8       |

    e''8      a'8       a'8       e''8      e''8      a'8       a'8       e''8      |
    e''8      a'8       b'8       c''8      d''8      c''8      b'8       e'8       |

    e''8      a'8       a'8       e''8      f''8      a'8       a'8       f''8      |
    g''8      b'8       b'8       g''8      e''8      g'8       g'8       e''8      |

    d''8      f'8       f'8       f''8      c''8      fis'8     fis'8     c''8      |

  }
  \alternative {

    {
      %         %         %         %         %         %         %         %         %         %
      b'8       b8        e'        gis'8     b'8       e'        gis'8     b'8       |
    }
    {
      %         %         %         %         %         %         %         %         %         %
      b'8       d'8       e'8       gis'8     a'8       r8        r4

    }

  }



}

\score {
  \new Staff \with {
    instrumentName = "Vl."
    shortInstrumentName = "Vl."
  } {
    \violin
  }
  \layout {
    \context {
      \Score
      \override TextScript.font-size = #-1
      \override TextScript.direction = #UP
      \override SpacingSpanner.base-shortest-duration = #(ly:make-moment 1/8)
      \override SpacingSpanner.shortest-duration-space = #2.0
    }
  }
  \midi { }
}