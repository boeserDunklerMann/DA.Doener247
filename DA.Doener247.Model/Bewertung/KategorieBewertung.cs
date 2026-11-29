using DA.Doener247.Model.Enums;

namespace DA.Doener247.Model.Bewertung
{
	/// <ChangeLog>
	/// <Create Datum="29.11.2026" Entwickler="DA" />
	/// </ChangeLog>
	/// <summary>Punktevergabe in einer Kategorie; eine Zeile je Kategorie und <see cref="DoenerBewertung"/>.</summary>
	public class KategorieBewertung : DoenerBase
	{
		/// <summary>Fremdschlüssel auf <see cref="DoenerBewertung"/></summary>
		public Guid BewertungId { get; set; }
		public BewertungsKategorie Kategorie { get; set; }
		/// <summary>
		/// Vergebene Punkte (0 bis <see cref="Gewichtung.MaxPunkte"/>).
		/// </summary>
		/// <remarks>Setter ohne Prüfung, damit das ORM unabhängig von der Spaltenreihenfolge laden kann. Zum Setzen <see cref="SetPunkte"/> verwenden.</remarks>
		public int Punkte { get; set; }
		/// <summary>Optionale Begründung, bspw. "Fleisch trocken"</summary>
		public string? Bemerkung { get; set; }

		/// <summary>Maximal erreichbare Punkte dieser Kategorie</summary>
		public int MaxPunkte => Gewichtung.MaxPunkte(Kategorie);

		/// <summary>Liegen die Punkte im gültigen Bereich?</summary>
		public bool IstGueltig => Punkte >= 0 && Punkte <= MaxPunkte;

		/// <summary>Setzt die Punkte mit Bereichsprüfung.</summary>
		/// <exception cref="ArgumentOutOfRangeException">Punkte kleiner 0 oder größer <see cref="MaxPunkte"/></exception>
		public void SetPunkte(int punkte)
		{
			if (punkte < 0 || punkte > MaxPunkte)
				throw new ArgumentOutOfRangeException(nameof(punkte), punkte, $"{Kategorie}: erlaubt sind 0 bis {MaxPunkte} Punkte.");
			Punkte = punkte;
		}
	}
}
