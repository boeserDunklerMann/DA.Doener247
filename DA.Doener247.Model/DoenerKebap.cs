using DA.Doener247.Model.Enums;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace DA.Doener247.Model
{
	/// <ChangeLog>
	/// <Create Datum="29.11.2026" Entwickler="DA" />
	/// </ChangeLog>
	internal class DoenerKebap : DoenerBase
	{
		public FleischArt Fleisch { get; set; }
		public List<Sosse> Sossen { get; set; } = [];
		public List<Salat> Salate { get; set; } = [];
		public VerzehrArt Verzehr { get; set; }
		public ProduktArt Produkt { get; set; }
		public string Bemerkung { get; set; } = "";
		/// <summary>
		/// Wo gekauft?
		/// </summary>
		public DoenerBistro? Bistro { get; set; }
	}
}