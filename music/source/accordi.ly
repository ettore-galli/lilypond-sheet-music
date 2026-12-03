\version "2.24.0"

\paper {
  #(set-paper-size "a4")
  indent = 0
  ragged-right = ##f
  ragged-last = ##f
  top-margin = 14\mm
  bottom-margin = 14\mm
  left-margin = 14\mm
  right-margin = 14\mm
  system-system-spacing = #'((basic-distance . 20) (minimum-distance . 16) (padding . 10))
  markup-system-spacing = #'((basic-distance . 4) (padding . 2))
}

\header {
  title = "Violin Chords — Major & Minor Keys"
  subtitle = "Diteggiature sulle note (Violin Lounge, Zlata 2022)"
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
    \override Fingering.staff-padding = #'0.6
    \override TextScript.self-alignment-X = #CENTER
    \override TextScript.extra-offset = #'(0 . 2.5)
    \override TextScript.font-size = #-1

    % ================= MAGGIORI =================
    <e'-1 c''-2 g''-2>1^\markup \bold "C Major"
    <d'-0 b'-1 g''-2>1^\markup \bold "G Major"
    <d'-0 a'-0 fis''-1>1^\markup \bold "D Major"
    <e'-1 cis''-2 a''-3>1^\markup \bold "A Major"
    <e'-1 b'-1 gis''-2>1^\markup \bold "E Major"
    <b'-2 fis''-2 dis''-3>1^\markup \bold "B Major"
    \break 

    <fis'-2 cis''-2 ais''-3>1^\markup \bold "F# Major"
    <eis'-1 cis''-2 gis''-2>1^\markup \bold "C# Major (2ª pos.)"
    <aes'-1 ees'-1 c''-2>1^\markup \bold "A♭ Major"
    <ees'-1 bes'-1 g''-2>1^\markup \bold "E♭ Major"
    <bes'-2 f''-2 d''-3>1^\markup \bold "B♭ Major"
    <f'-2 c''-2 a''-3>1^\markup \bold "F Major"
    \break 

    <ees'-1 c''-2 g''-2>1^\markup \bold "C Minor"
    <d'-0 bes'-1 g''-2>1^\markup \bold "G Minor"
    <d'-0 a'-0 f''-1>1^\markup \bold "D Minor"
    <e'-1 c''-2 a''-3>1^\markup \bold "A Minor"
    <e'-1 b'-1 g''-2>1^\markup \bold "E Minor"
    <b'-2 fis''-2 d''-3>1^\markup \bold "B Minor"
    \break 

    <fis'-2 cis''-2 a''-3>1^\markup \bold "F# Minor"
    <e'-1 cis''-2 gis''-2>1^\markup \bold "C# Minor"
    <aes'-1 ees'-1 ces''-2>1^\markup \bold "A♭ Minor"
    <ees'-1 bes'-1 ges''-2>1^\markup \bold "E♭ Minor"
    <bes'-2 f''-2 des''-3>1^\markup \bold "B♭ Minor"
    <f'-2 c''-2 aes''-3>1^\markup \bold "F Minor"
  }
}