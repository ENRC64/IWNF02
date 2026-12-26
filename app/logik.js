// Fachliche Logik der App. Alles, was gerechnet wird, steht hier, damit es getestet werden kann.

export function begruessung(name) {
  const sauber = String(name ?? '');
  return sauber ? `Hallo ${sauber}!` : 'Hallo!';
}
