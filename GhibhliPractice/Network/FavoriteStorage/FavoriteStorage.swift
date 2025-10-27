import Foundation

protocol FavoriteStorage {
    func load() -> [String]
    func save(idS: [String])
}
