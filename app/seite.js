// Verbindet die Seite mit der Logik.
import { begruessung } from './logik.js';

const eingabe = document.getElementById('name');
const ausgabe = document.getElementById('ausgabe');

eingabe.addEventListener('input', () => {
  ausgabe.textContent = begruessung(eingabe.value);
});
