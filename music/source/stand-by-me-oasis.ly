\version "2.24.0"
\paper{
  indent = 0
}
\header {
  title = "Stand by me"
  composer = "Oasis"
  tagline = ##f
}

global = {
  \key c \major
  \time 4/4
  % \tempo "Slowly" 4 = 72
}

violin = {
  \global
  \clef treble

  \mark \markup "Intro"
  R1*2

  \break

  \mark \markup "Strofa"
  \repeat volta 2 {
    <e'-1 c''-2>1           |
    <e'-1 b'-1>1            |
    <f'-2 c''-2>1           |
    <g'-2 b'-1>1            |
    <<
      {
        b'1-1
      }
      \\
      {
        g'2-3 f'2-2
      }
    >>                      |

  }
  {
    <f'-2 c''-2>1           |
    <g-0 d'-0 b'-1>1        |
    <<
      {
        c''2-2 b'2-1
      }
      \\
      {
        e'1-1
      }
    >>                  |
    <a-1 e'-1 a'-0>1    |
    <a-1 d'-0>1         |
    <a-1 f'-2>1         |
    <b-2 g'-3>1         |
    <b-2 g'-3>1         |
  }

  \break

  \mark \markup "Rit."
  \repeat volta 2 {
    <e'-1 c''-2>1           |
    <e'-1 b'-1>1            |
    <a-1 d'-0>1             |
    <a-1 d'-0>4   <a-1 f'-2>4 <bes-2 f'-2>4 <b-2 g'-3>4

  }

  \break


  % c'1\fermata |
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