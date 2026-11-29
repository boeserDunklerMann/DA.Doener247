using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace DA.Doener247.Model.Bewertung.Kategorie
{
	/// <ChangeLog>
	/// <Create Datum="29.11.2026" Entwickler="DA" />
	/// </ChangeLog>
	public class KategorieBase
	{
		/// <summary>
		/// Anzahl der Sternchen für diese Kategorie
		/// </summary>
		public int BewertungsPunkte { get; set; }
		public virtual int MaxPunkte => 5;
	}
}
