using DA.Doener247.Model.Enums;

namespace DA.Doener247.Model.Bewertung
{
	/// <ChangeLog>
	/// <Create Datum="29.11.2026" Entwickler="DA" />
	/// </ChangeLog>
	/// <summary>Zentrale Gewichtung der Bewertungskategorien (maximal erreichbare Punkte je Kategorie).</summary>
	public static class Gewichtung
	{
		/// <summary>Maximal erreichbare Punkte je Kategorie</summary>
		public static readonly IReadOnlyDictionary<BewertungsKategorie, int> Max = new Dictionary<BewertungsKategorie, int>
		{
			[BewertungsKategorie.Fleisch] = 20,
			[BewertungsKategorie.Brot] = 5,
			[BewertungsKategorie.Salat] = 5,
			[BewertungsKategorie.Sosse] = 5,
			[BewertungsKategorie.Zutaten] = 5,
			[BewertungsKategorie.Portionsgroesse] = 5,
			[BewertungsKategorie.Zubereitung] = 5,
			[BewertungsKategorie.PreisLeistung] = 5,
			[BewertungsKategorie.Gesamteindruck] = 5,
		};

		/// <summary>Maximal erreichbare Gesamtpunktzahl über alle Kategorien</summary>
		public static int MaxGesamt => Max.Values.Sum();

		/// <summary>Maximal erreichbare Punkte der angegebenen Kategorie</summary>
		public static int MaxPunkte(BewertungsKategorie kategorie) => Max[kategorie];

		/// <summary>Summe der vergebenen Punkte</summary>
		public static int Gesamtpunkte(IEnumerable<KategorieBewertung> kategorien) => kategorien.Sum(k => k.Punkte);

		/// <summary>Erreichte Punkte in Prozent der maximal möglichen Gesamtpunktzahl (0–100)</summary>
		public static double Prozent(IEnumerable<KategorieBewertung> kategorien) => 100.0 * Gesamtpunkte(kategorien) / MaxGesamt;
	}
}
