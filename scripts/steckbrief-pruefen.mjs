// Prüft, ob PROJEKT.md alle Pflichtfelder enthält und keine Platzhalter mehr drinstehen.
import { readFileSync, existsSync } from 'node:fs';

const pflichtfelder = ['Name', 'Verantwortlich', 'Zweck', 'Nutzer', 'Daten', 'Status'];
const platzhalter = /bitte ausfüllen|todo|\?\?\?/i;

if (!existsSync('PROJEKT.md')) {
  console.error('FEHLER: Die Datei PROJEKT.md fehlt. Lege sie aus der Vorlage neu an.');
  process.exit(1);
}

const text = readFileSync('PROJEKT.md', 'utf8');
const fehler = [];

for (const feld of pflichtfelder) {
  const zeile = text.match(new RegExp(`\\*\\*${feld}:\\*\\*(.*)`));
  if (!zeile) fehler.push(`Feld „${feld}“ fehlt.`);
  else if (!zeile[1].trim() || platzhalter.test(zeile[1])) fehler.push(`Feld „${feld}“ ist nicht ausgefüllt.`);
}

if (fehler.length) {
  console.error('FEHLER im Projektsteckbrief PROJEKT.md:');
  for (const f of fehler) console.error(`- ${f}`);
  process.exit(1);
}
console.log('Projektsteckbrief ist vollständig.');
