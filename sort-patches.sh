#!/bin/bash
# sort-patches.sh
# Sortiert die Abstraktionen von ab-pd thematisch in Unterordner.
# Jede Abstraktion wandert zusammen mit ihrer Hilfedatei.
#
#   bash sort-patches.sh --dry-run   nur anzeigen, nichts verschieben
#   bash sort-patches.sh             ausfuehren
#
# Versionierte Dateien werden mit "git mv" verschoben (Historie
# bleibt erhalten, Aenderungen sind direkt gestaged), alle anderen
# mit "mv". Bereits vorhandene Ziele werden nie ueberschrieben.

set -eu
cd "$(dirname "$0")"
ROOT=$(pwd)

DRY=0
[ "${1:-}" = "--dry-run" ] && DRY=1

GIT=0
git rev-parse --is-inside-work-tree >/dev/null 2>&1 && GIT=1

RENAMED=""   # im Probelauf: Namen, die erst durch ren() entstehen

run() {
  if [ "$DRY" = 1 ]; then echo "    $*"; else "$@"; fi
}

to() {
  dest=$1; shift
  echo "$dest/"
  [ -d "$dest" ] || run mkdir -p "$dest"
  for f in "$@"; do
    if [ ! -e "$f" ]; then
      case " $RENAMED " in
        *" $f "*) run mv -- "$f" "$dest/"; continue ;;
      esac
      echo "    !! nicht gefunden: $f" >&2; continue
    fi
    if [ -e "$dest/$f" ]; then
      echo "    !! existiert schon: $dest/$f" >&2; continue
    fi
    if [ "$GIT" = 1 ] &&
       git ls-files --error-unmatch -- "$f" >/dev/null 2>&1; then
      run git mv -- "$f" "$dest/"
    else
      run mv -n -- "$f" "$dest/"
    fi
  done
}

# ---------------------------------------------------------------
# Hilfedateien so benennen, wie Pd sie erwartet (<name>-help.pd),
# damit Rechtsklick > Hilfe funktioniert.

ren() {
  src=$1; dst=$2
  echo "umbenennen: $src -> $dst"
  if [ ! -e "$src" ]; then
    echo "    !! nicht gefunden: $src" >&2; return 0
  fi
  if [ -e "$dst" ]; then
    echo "    !! existiert schon: $dst" >&2; return 0
  fi
  RENAMED="$RENAMED $dst"
  if [ "$GIT" = 1 ] &&
     git ls-files --error-unmatch -- "$src" >/dev/null 2>&1; then
    run git mv -- "$src" "$dst"
  else
    run mv -n -- "$src" "$dst"
  fi
}

ren quant_help.pd quant-help.pd
ren hdrec-help.pd hdrec~-help.pd
echo

# ---------------------------------------------------------------

to audio \
  bass-boost.pd bass-boost-help.pd \
  eq-pow-mix~.pd eq-pow-mix~-help.pd \
  inswitch~.pd inswitch~-help.pd \
  outswitch~.pd outswitch~-help.pd

# Abstraktionen anderer Autoren (laut Copyright-Vermerk)
to collected \
  curved.pd curved-help.pd \
  dcblock~.pd dcblock~-help.pd \
  dust.pd dust-help.pd \
  list-sum.pd list-sum-help.pd \
  range.pd range-help.pd

to control \
  each.pd each-help.pd \
  init.pd init-help.pd \
  inswitch.pd inswitch-help.pd \
  outswitch.pd outswitch-help.pd \
  key-lock.pd key-lock-help.pd \
  konrad.pd konrad-help.pd \
  line-receive.pd line-receive-help.pd \
  mod-inv.pd mod-inv-help.pd \
  once.pd once-help.pd \
  one-bang.pd one-bang-help.pd \
  revtgl.pd revtgl-help.pd \
  symbol-change.pd symbol-change-help.pd \
  symmetric-gate.pd symmetric-gate-help.pd

to dynamics \
  adc-min-max~.pd adc-min-max~-help.pd \
  arenv~.pd arenv~-help.pd \
  expenv~.pd expenv~-help.pd \
  exp-env~.pd exp-env~-help.pd \
  normalize~.pd normalize~-help.pd \
  rnd-bang-env.pd rnd-bang-env-help.pd \
  vu-meter.pd vu-meter-help.pd

to in-out \
  8-in-out~ \
  dac-4to2.pd dac-4to2-help.pd \
  input~.pd input~-help.pd \
  output~.pd output~-help.pd \
  speaker-test.pd speaker-test-help.pd

to lists \
  list-normalise-sum.pd list-normalise-sum-help.pd \
  nth.pd nth-help.pd

to math \
  bitoun~.pd bitoun~-help.pd \
  untobi~.pd untobi~-help.pd \
  unsig~.pd unsig~-help.pd \
  decimal.pd decimal-help.pd \
  delta.pd delta-help.pd \
  frandom.pd frandom-help.pd \
  frand-sym.pd frand-sym-help.pd \
  norep_random.pd norep_random-help.pd \
  ptoc.pd ptoc-help.pd \
  quant.pd quant-help.pd \
  round.pd round-help.pd

to pitch \
  combtones.pd combtones-help.pd \
  ftoc.pd ftoc-help.pd \
  fton.pd fton-help.pd \
  hz-to-semi.pd hz-to-semi-help.pd \
  pitchshift-tape~.pd pitchshift-tape~-help.pd \
  semi2srt.pd semi2srt-help.pd \
  transp-hz-semi.pd transp-hz-semi-help.pd \
  ttof.pd ttof-help.pd

to samples \
  1-4.wav \
  1-4-reverse.wav \
  1-4reverse-spoken.wav \
  1-4reverse-spoken-reverse.wav

to sequencing \
  cuelist \
  cuelist+clock \
  kbstep.pd kbstep-help.pd

to soundfiles \
  hdrec~.pd hdrec~-help.pd \
  make_pathname.pd make_pathname-help.pd \
  playlist.pd playlist-help.pd playlist.txt \
  snd-duration.pd snd-duration-help.pd \
  timed-recording.pd timed-recording-help.pd

to spatialisation \
  eq-pow-pan~.pd eq-pow-pan~-help.pd \
  rnd-pos.pd rnd-pos-help.pd \
  spat-control-4ch \
  spat-control-8ch

to synthesis \
  fm~.pd fm~-help.pd \
  moddel~.pd moddel~-help.pd \
  pulse~.pd pulse~-help.pd

to system \
  audio-on-off.pd \
  guinogui.pd guinogui-help.pd

to timing \
  bangs.pd bangs-help.pd \
  beat-to-bpm.pd beat-to-bpm-help.pd \
  bpm-to-beat.pd bpm-to-beat-help.pd \
  clock.pd clock-help.pd \
  delmetro.pd delmetro-help.pd \
  entry_points.pd entry_points-help.pd \
  hourglass.pd hourglass-help.pd \
  mm-measures-to-min-secs.pd \
  rnd-bang.pd rnd-bang-help.pd \
  score-duration.pd score-duration-help.pd \
  time-converter.pd time-converter-help.pd \
  timed-bangs.pd timed-bangs-help.pd \
  timed-gate.pd timed-gate-help.pd \
  timed-interval.pd timed-interval-help.pd

to utilities \
  hnslider.pd hnslider-help.pd \
  node.pd node-help.pd \
  node~.pd node~-help.pd

# ---------------------------------------------------------------
# Verweise auf die Testklaenge zeigen jetzt nach ../samples/

fix() {
  file=$1; expr=$2
  echo "Pfad anpassen: $file"
  if [ "$DRY" = 0 ] && [ -f "$file" ]; then
    perl -pi -e "$expr" "$file"
    [ "$GIT" = 1 ] && git add -- "$file" 2>/dev/null || true
  fi
}

fix soundfiles/snd-duration-help.pd \
  's{(#X msg \d+ \d+ )(1-4\.wav;)}{$1../samples/$2}'
fix dynamics/vu-meter-help.pd \
  's{open 1-4\.wav;}{open ../samples/1-4.wav;}'
fix soundfiles/playlist.txt \
  's{^(?!\.\./samples/)(\S+\.wav)}{../samples/$1}'

# Hilfedatei verwendete noch den alten Namen [hz2semi]
fix pitch/hz-to-semi-help.pd \
  's{^(#X obj -?\d+ -?\d+ )hz2semi;}{$1hz-to-semi;}'

# ---------------------------------------------------------------

echo
if [ "$DRY" = 1 ]; then
  echo "Probelauf - es wurde nichts veraendert."
  exit 0
fi

echo "Fertig. Im Hauptordner verblieben:"
ls -A | grep -v '^\.git$' | sed 's/^/    /'
echo
echo "Damit Pd die Abstraktionen weiterhin findet, diese Ordner"
echo "unter Einstellungen > Pfad (Preferences > Path) eintragen:"
for d in audio collected control dynamics in-out lists \
         math pitch sequencing soundfiles \
         spatialisation synthesis system timing utilities; do
  echo "    $ROOT/$d"
done
