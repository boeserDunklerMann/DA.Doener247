namespace DA.Doener247.Model.Enums
{
	/// <ChangeLog>
	/// <Create Datum="29.11.2026" Entwickler="DA" />
	/// </ChangeLog>
	/// <summary>Es muss nicht immer Döner sein, oftmals wird in Bistros mehr angeboten</summary>
	public enum ProduktArt
	{
		Doener,
		/// <summary>
		/// mit Quietschkäse z.B.
		/// </summary>
		DoenerVegetarisch,
		/// <summary>
		/// mit Seitan z.B.
		/// </summary>
		DoenerVegan,
		DoenerTeller,
		DoenerBox,
		Dueruem,
		Lahmacun,
		/// <summary>
		/// z.B. Burger, Döner-Hawaii, etc. näher spezifizieren im Freitext
		/// </summary>
		sonstiges
	}
}
