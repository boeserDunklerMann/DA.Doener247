namespace DA.Doener247.Model.Enums
{
	/// <ChangeLog>
	/// <Create Datum="29.11.2026" Entwickler="DA" />
	/// </ChangeLog>
	/// <summary>Kategorien, in denen ein Döner-Produkt bewertet wird. Gewichtung siehe <see cref="Bewertung.Gewichtung"/>.</summary>
	public enum BewertungsKategorie
	{
		Fleisch,
		Brot,
		Salat,
		Sosse,
		/// <summary>Zusammenspiel der Zutaten</summary>
		Zutaten,
		Portionsgroesse,
		Zubereitung,
		PreisLeistung,
		Gesamteindruck
	}
}
