namespace DA.Doener247.Model.Bewertung
{
	/// <ChangeLog>
	/// <Create Datum="29.11.2026" Entwickler="DA" />
	/// <Change Datum="29.11.2026" Entwickler="DA">Kategorien als eigene Tabelle (KategorieBewertung), Bezug zu Produkt/Bistro, Preis, Besuchsdatum</Change>
	/// </ChangeLog>
	/// <summary>Bewertung eines Produkts bei einem Besuch. Die Punkte je Kategorie stehen in <see cref="KategorieBewertung"/>.</summary>
	public class DoenerBewertung : DoenerBase
	{
		/// <summary>Fremdschlüssel auf das bewertete Produkt</summary>
		public Guid DoenerKebapId { get; set; }
		/// <summary>Fremdschlüssel auf das Bistro, in dem gekauft wurde</summary>
		public Guid BistroId { get; set; }
		/// <summary>Tag des Verzehrs (kann vom Speicherzeitpunkt abweichen)</summary>
		public DateTime BesuchDatum { get; set; }
		/// <summary>Bezahlter Preis in Euro</summary>
		public decimal? Preis { get; set; }
		/// <summary>Würde man ihn wieder kaufen?</summary>
		public bool? WiederKaufen { get; set; }
		public string? Bemerkung { get; set; }
	}
}
