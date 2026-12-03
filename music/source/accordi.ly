\version "2.24.0"

\paper {
  #(set-paper-size "a4")
  #(define fonts
    (set-global-fonts
     #:roman "DejaVu Sans"
     #:sans "DejaVu Sans"
     #:typewriter "DejaVu Sans Mono"
    ))
  indent = 0
  ragged-right = ##f
  ragged-last = ##f
  top-margin = 14\mm
  bottom-margin = 14\mm
  left-margin = 14\mm
  right-margin = 14\mm
  system-system-spacing = #'((basic-distance . 20) (minimum-distance . 20) (padding . 10))
  markup-system-spacing = #'((basic-distance . 10) (minimum-distance . 10) (padding . 6))

 bookTitleMarkup = \markup {
    \column {

      \vspace #0.5    

      \fill-line  { 
        \null
        \fontsize #5 \bold \fromproperty #'header:title
        \null
      }

      \vspace #0.5    

      \fill-line  { 
        \null
        \fontsize #2 \bold \fromproperty #'header:subtitle
        \null
      }

    }
  }
  scoreTitleMarkup = \markup {
    \column {
      \vspace #0.5    
      \fill-line  { 
        \null
        \fontsize #'0.2 \fromproperty #'header:piece
        \null
      }
    }
  }
}

\header {
  title = "Violin Chords Chart"
  subtitle = "(Violin Lounge, Zlata 2022)"
  piece = "https://www.violinlounge.com/blog/violin-chord-charts-for-all-major-and-minor-keys"
  tagline = ##f
}

\score {
  \new Staff \with {
    \override StaffSymbol.staff-space = #1.0
    \remove "Time_signature_engraver"
  } {
    \clef treble
    \key c \major
    \time 4/4
    \set fingeringOrientations = #'(right)
    \override TextScript.self-alignment-X = #CENTER
    % \override TextScript.font-size = #-1
    \override TextScript.outside-staff-priority = ##f
    \override TextScript.Y-offset = #5.5
    \override TextScript.baseline-skip = #0

    <e'-1 c''-2 g''-2>1^\markup "C"
    <d'-0 b'-1 g''-2>1^\markup "G"
    <d'-0 a'-0 fis''-1>1^\markup "D"
    <e'-1 cis''-2 a''-3>1^\markup "A"
    <e'-1 b'-1 gis''-2>1^\markup "E"
    <b'-2 fis''-2 dis''-3>1^\markup "B"
    \break 

    <fis'-2 cis''-2 ais''-3>1^\markup "F#"
    <eis'-1 cis''-2 gis''-2>1^\markup "C# (2ª pos.)"
    <aes'-1 ees'-1 c''-2>1^\markup "A♭"
    <ees'-1 bes'-1 g''-2>1^\markup "E♭"
    <bes'-2 f''-2 d''-3>1^\markup "B♭"
    <f'-2 c''-2 a''-3>1^\markup "F"
    \break 

    <ees'-1 c''-2 g''-2>1^\markup "C m"
    <d'-0 bes'-1 g''-2>1^\markup "G m"
    <d'-0 a'-0 f''-1>1^\markup "D m"
    <e'-1 c''-2 a''-3>1^\markup "A m"
    <e'-1 b'-1 g''-2>1^\markup "E m"
    <b'-2 fis''-2 d''-3>1^\markup "B m"
    \break 

    <fis'-2 cis''-2 a''-3>1^\markup "F# m"
    <e'-1 cis''-2 gis''-2>1^\markup "C# m"
    <aes'-1 ees'-1 ces''-2>1^\markup "A♭ m"
    <ees'-1 bes'-1 ges''-2>1^\markup "E♭ m"
    <bes'-2 f''-2 des''-3>1^\markup "B♭ m"
    <f'-2 c''-2 aes''-3>1^\markup "F m"
  }
}