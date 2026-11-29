using SQLite;
using DA.Doener247.Model;
using DA.Doener247.Model.Bewertung;
using System.Reflection.Metadata.Ecma335;

namespace DA.Doener247.SQliteAccess
{
	/// <ChangeLog>
	/// <Create Datum="27.11.2026" Entwickler="DA" />
	/// <Change Datum="29.11.2026" Entwickler="DA">Tabellen DoenerBewertung und KategorieBewertung anlegen</Change>
	/// <Change Datum="29.11.2026" Entwickler="DA">Lese-Methoden für Bewertungen</Change>
	/// </ChangeLog>
	public class DbContext(string databasePath)
	{
		private SQLiteAsyncConnection? _db;

		private async Task InitAsync()
		{
			if (_db != null) return;
			_db = new SQLiteAsyncConnection(databasePath, SQLiteOpenFlags.ReadWrite | SQLiteOpenFlags.Create | SQLiteOpenFlags.SharedCache);
			await _db.CreateTableAsync<Salat>(CreateFlags.ImplicitPK | CreateFlags.ImplicitIndex);
			await _db.CreateTableAsync<Sosse>(CreateFlags.ImplicitPK | CreateFlags.ImplicitIndex);
			await _db.CreateTableAsync<DoenerBewertung>(CreateFlags.ImplicitPK | CreateFlags.ImplicitIndex);
			await _db.CreateTableAsync<KategorieBewertung>(CreateFlags.ImplicitPK | CreateFlags.ImplicitIndex);
		}

		#region TableGetter-methods
		public async Task<List<Salat>> GetSalatsAsync()
		{
			await InitAsync();
			return await _db!.Table<Salat>().ToListAsync();
		}

		public async Task<List<Sosse>> GetSossenAsync()
		{
			await InitAsync();
			return await _db!.Table<Sosse>().ToListAsync();
		}

		/// <summary>Alle Bewertungen, neueste zuerst</summary>
		public async Task<List<DoenerBewertung>> GetBewertungenAsync()
		{
			await InitAsync();
			return await _db!.Table<DoenerBewertung>().OrderByDescending(b => b.BesuchDatum).ToListAsync();
		}

		/// <summary>Einzelne Bewertung oder <c>null</c>, wenn nicht vorhanden</summary>
		public async Task<DoenerBewertung?> GetBewertungAsync(Guid id)
		{
			await InitAsync();
			return await _db!.FindAsync<DoenerBewertung>(id);
		}

		/// <summary>Alle Bewertungen eines Bistros, neueste zuerst</summary>
		public async Task<List<DoenerBewertung>> GetBewertungenFuerBistroAsync(Guid bistroId)
		{
			await InitAsync();
			return await _db!.Table<DoenerBewertung>().Where(b => b.BistroId == bistroId).OrderByDescending(b => b.BesuchDatum).ToListAsync();
		}

		/// <summary>Alle Bewertungen eines Produkts, neueste zuerst</summary>
		public async Task<List<DoenerBewertung>> GetBewertungenFuerDoenerAsync(Guid doenerKebapId)
		{
			await InitAsync();
			return await _db!.Table<DoenerBewertung>().Where(b => b.DoenerKebapId == doenerKebapId).OrderByDescending(b => b.BesuchDatum).ToListAsync();
		}

		/// <summary>Die Kategorie-Punkte einer Bewertung, sortiert nach Kategorie</summary>
		public async Task<List<KategorieBewertung>> GetKategorieBewertungenAsync(Guid bewertungId)
		{
			await InitAsync();
			return await _db!.Table<KategorieBewertung>().Where(k => k.BewertungId == bewertungId).OrderBy(k => k.Kategorie).ToListAsync();
		}
		#endregion

		public async Task<int> SaveAsync(DoenerBase entry)
		{
			await InitAsync();
			// TODO DA: hier ChangeDate pflegen
			if (entry.CreationDate.HasValue)
			{
				// wurde schonmal gespeichert -> Update & ChangeDate
				entry.ChangeDate = DateTime.UtcNow;
				return await _db!.UpdateAsync(entry);
			}
			else
			{
				// ist neu -> Insert & CreationDate & ChangeDate
				entry.ChangeDate = entry.CreationDate = DateTime.UtcNow;
				return await _db!.InsertAsync(entry);
			}
		}

		public async Task<int>DeleteAsync(DoenerBase entry)
		{
			await InitAsync();
			return await _db!.DeleteAsync(entry);
		}
	}
}