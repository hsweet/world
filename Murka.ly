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
  \key c \minor
  \time 4/4
  \set Score.rehearsalMarkFormatter = #format-mark-box-alphabet
}

%#################################### Melody ########################
melody = \relative c'' {
  \global
  %\partial 4 g4    %lead in notes

  g8 g fs g af g(g4)
  f8 ef d ef d c(c4)
  c'8 c b c d c b c
  <<d,1 f b d>>

  ef8 d c b d c(c 4)
  c8 bf af  g bf af(af4)
  g8 g bf af g f ef d
  c2 r \bar "|."

  ef4 c r8 ef d c|
  f4 ef8 d(d4) r| %error in original ***********
  d4 b r8 d c b|
  ef4 d8 c (c4) r|  % and here

  c4 af r8 c b c|
  ef4 d8 c(c) g af g  % ef4 d8 c(c) g fs g was not playable
  ef'2 d
  c2 r4 ef8 fs

  %{ duplicate of first part
  g8 g fs g af g(g4)
  f8 ef d ef d c(c4)
  af'8 af b af d c b c|
  <<d,1 f b d>>

  ef8 d c b d c(c4)
  c8 bf af g bf af(af4)
  g8 g bf af g f ef d
  c4 g' a b   % chords

  ef8 d c b d c(c4)
  c8 bf af g bf af(af4)
  g8 g fs g ef d c b
  <<c1 ef g c>>
  %}

}


%{
end = \relative c'' {
  \global

  %s1*4
  g8 g fs g af g(g4)
  f8 ef d ef d c(c4)
  af'8 af b af d c b c|
  <<d,1 f b d>>

  ef8 d c b d c(c4)
  c8 bf af g bf af(af4)
  g8 g bf af g f ef d
  c4 g' a b   % chords

  ef8 d c b d c(c4)
  c8 bf af g bf af(af4)
  g8 g fs g ef d c b
  <<c1 ef g c>>
}
%}
%################################# Lyrics #####################
\addlyrics{
  \set stanza = #"1. "
  Once a gang from Ros -- tov rolled in -- o O -- des -- sa
  Crooks and sharp -- ers made a mot -- ley crew
  Gang -- sters were in -- volved in sha -- dy busi -- ness deal -- ings
  And Che -- kal was watch -- ing them as -- kew

  Mur -- ka, you are my pus -- sey cat
  Mur -- ka, you are my kit -- ten brat
  Mur -- ka, Ma -- ru -- sya Kli -- mo -- va
  For -- give your lov -- er cub

}
\addlyrics{
  \set stanza = #"1. "
  In the night -- time dark -- ness just the wind is howl -- ing,
  As goon coun -- cil gath -- ered in town square
  Hoo -- li -- gans and mob -- sters, vi -- cious out -- law men -
  Called an ur  -- gent meet -- ing to be there.

  Mur -- ka, ty moy Mur -- yo -- no -- chek,
  Mur -- ka, ty moy kot -- yo -- no -- chek,
  Mur -- ka, Ma -- ru -- sya Kli -- mo -- va,
  Pros -- ti lyub -- i -- mo -- go!
}
%################################# Chords #######################
harmonies = \chordmode {
  c1:m
  g2:7 c2:m
  ef2 d2:7
  g1
  c1:m
  c2:7 f2:m
  c2:m  g2
  c1:m    % askew
  %  chorus
  % Murka
  c1:m
  f2:m c2:m
  g1
  c2:7 %brat
  f2:m

}


\score {
  % transpose score below
  %\transpose c d
  <<
    \new ChordNames {
      \set chordChanges = ##f
      \harmonies
    }
    %\new Staff \end
    \new Staff   \melody

  >>
  \header{
    title= "Murka"
    subtitle=""
    composer= ""

    instrument =""
    arranger= ""
  }
  \midi{\tempo 4 = 120}
  \layout{indent = 1.0\cm}
}
%{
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

%{
[Cm]Once a gang from Rostov [G7]rolled into O[Cm]dessa,
[Ef]Crooks and sharpers made [D7]up motley [G]crew.
[Cm]Gangsters were involved in [C7]shady business [Fm]dealings,
And [Cm]CheKa1 was [G]watching them [Cm]askew.

In the nighttime darkness just the wind is howling,
As goon council gathered in flea mart -
Hooligans and mobsters, vicious outlaw men
Called an urgent meeting to take part.

Femme addressed the crowd, Murka was her nickname,
She was bold and cunning to the bone.
Even vicious mobsters were afraid of Murka,
For she led a life of thieving crone.

{soc}
[Cm]Murka, you are my [Fm]pussy[G]cat,2
[G]Murka, you are my [Cm]kitten [C7]brat,
[Fm]Murka, Marusya Klimo[Cm]va,
Forgive your [D7]lov[G]er [Cm]cub!
{eoc}

Then the setbacks started, cop raids and the round-ups,
Many of my brothers bit the dust.
How can we learn sooner who has turned a squealer,
To avenge betrayal of mob trust.

Once, on gang assignment, I got rather thirsty,
And we stopped at swanky restaurant's bar.
Murka sat in there in the leather jacket,3
Her revolver4 was seen from afar.


Murka, what's the matter, what have you been lacking?
Did I not dress you up like a doll?
Golden rings and bracelets, pricey skirts and jackets
Did I not procure for you at all?

Greetings, dear Murka, oh, my Murka darling,
Greetings, dear Murka, and goodbye!
You've destroyed my business, you've betrayed my brothers,
And for that now you are gonna die!

Murka, you are my pussycat,
Murka, you are my kitten brat,
Murka, Marusya Klimova,
Forgive your lover cub!

----------------------------

Pribyla v Odessu banda iz Rostova,
V bande byli urki, shulerya.
Banda zanimalas' tyomnymi delami,
I za ney sledilo GubChK.

Temnota noch'naya, tol'ko veter voyet,
A v razvale sobralsya sovet -
Eto khuligany, zlye urkagany,
Sobirali srochny komitet.

Rech' derzhala baba, zvali yeyo Murka,
Khitraya i smelaya byla.
Dazhe zlye urki - i te boyalis' Murki,
Vorovskuyu zhizn' ona vela.

Murka, ty moy Muryonochek,
Murka, ty moy kotyonochek,
Murka, Marusya Klimova,
Prosti lyubimogo!

Vot poshli provaly, nachalis' oblavy,
Mnogoe stalo nashikh propadat'.
Kak uznat' skoreye, kto zhe stal shalavoy,
Chtoby za izmenu pokarat'.

Raz poshli na delo, vypit' zakhotelos',
My zashli v fartovyy restoran.
Tam sidela Murka v kozhanoy tuzhurke,
A iz-pod poly torchal nagan.

Murka, v ch'yom zhe delo, chto ty ne imela?
Razve ya tebya ne odeval?
Kol'tsa i braslety, yubki i zhakety
Razve zh ya tebe ne dobyval?

Zdravstvuy, moya Murka, Murka dorogaya,
Zdravstvuy, moya Murka, i proshchay!
Ty zashukheryila vsyu nashu malinu,
A teper' maslinu poluchay!

Murka, ty moy Muryonochek,
Murka, ty moy kotyonochek,
Murka, Marusya Klimova,
Prosti lyubimogo!
%}