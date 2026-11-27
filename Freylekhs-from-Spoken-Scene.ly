\version "2.24.0"
\include "english.ly"
%\pointAndClickOff
\paper{
  tagline = #ff
  print-all-headers = ##t
  #(set-paper-size "letter")
}
date = #(strftime "%d-%m-%Y" (localtime (current-time)))

\markup{ \italic{ \date }  }

%\markup{ Got something to say? }

global = {
  \clef treble
  \key d \minor
  \time 2/4
  \set Score.rehearsalMarkFormatter = #format-mark-box-alphabet
}

%#################################### Melody ########################
melody = \relative c' {
  \global
  %\partial 4 g4    %lead in notes
  \repeat volta 2{
    \mark \default
    d8 a d f
    a8 a a4
    g8 f g a
    g8 g g4|

    f8 g4 f8
  }
  \alternative{
    {
      f8 e e d|
      f2~ f
    }
    {
      f8 ef ef d
      d2~d
    }
  }

  \repeat volta 2{
    \mark \default
    c'8 d4 c8
    c8 bf bf a
    a4 d
    d,2

    c'8 d4 c8
    f4 ef16 d ef8|
    d2~
    d2

    c8 d4 c8
    c8 bf bf a
    a8 g g f
    f4 c

    f8 g4 f8
    f8 ef ef d
    d2~
    d2


  }

  \repeat volta 2{
    \mark \default
    c'4 bf8 a
    c4 bf8 a
    c4 bf
    a4 g8 f

    a4 bf
    c4 d
    c2~
    c2

    c4 bf8 a
    c4 bf8 a
    c4 bf
    a4 g8 f
    f8 g4 f8
    f8 ef ef d
    d2~
    d2

  }
  \alternative{
    {}
    {}
  }

}

%################################# Chords #######################
harmonies = \chordmode {
  d2*2:m
  g2*2:m
  d2:m
  d2*3:m %ist end
  a2  %2nd end
  d2*2:m
  %b
  g2*2:m
  d2*2:m
  g2*2:m
  d2*2:m
  g2*2:m
  f2*2
  a2*2
  d2*2:m
  %c
  f2*12
  a2*2
  d2*2
}

\score {
  % transpose score below
  %\transpose d a
  <<
    \new ChordNames {
      \set chordChanges = ##f
      \harmonies
    }
    \new Staff   \melody
  >>
  \header{
    title= "Freylekhs from Spoken Scene"
    subtitle=""
    composer= ""
    instrument = "Violin"
    arranger= ""
  }
  \midi{\tempo 4 = 120}
  \layout{indent = 1.0\cm}
}

%{
\markup{~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ }
\markup{}
\markup{}

% more verses:
\markup{}
\markup {
  \font-size #2
  \fill-line {
    \hspace #0.1 % distance from left margin
    \column {
      \line { "1."
\column {
 ""
}
      }
      \hspace #0.2 % vertical distance between verses
      \line { "2."
\column {
""
}
      }
    }
    \hspace #0.1  % horiz. distance between columns
    \column {
      \line { "3."
\column {
 ""
}
      }
      \hspace #0.2 % distance between verses
      \line { "4."
\column {
""
}
      }
    }
    \hspace #0.1 % distance to right margin
  }
}

%}