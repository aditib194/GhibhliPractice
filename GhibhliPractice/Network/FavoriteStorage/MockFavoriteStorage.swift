import Foundation

struct MockFavoriteStorage: FavoriteStorage {
    
    func load() -> [String] {
        ["2baf70d1-42bb-4437-b551-e5fed5a87abe"]
    }
    
    func save(idS: [String]) {
        
    }
}
