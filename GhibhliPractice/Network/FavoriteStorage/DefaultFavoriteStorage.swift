import Foundation

struct DefaultFavoriteStorage: FavoriteStorage {
    
    let key = "GhibliExplorer.FavoriteFilms"
    
    func load() -> [String] {
        let array = UserDefaults.standard.stringArray(forKey: key) ?? []
         return array
    }
    
    func save(idS: [String]) {
        UserDefaults.standard.set(idS, forKey: key)
    }
}
