import Foundation
import Observation

@Observable
class FavoritesViewModel {
    
    var idS: [String] = []
    
    let service: FavoriteStorage
  
    init( service: FavoriteStorage = DefaultFavoriteStorage()) {
        self.service = service
    }
    
    func load() {
        idS = service.load()
    }
    
    func toggleFavorite(filmID: String) {
        if idS.contains(filmID) {
            idS.removeAll { $0 == filmID }
        } else {
            idS.append(filmID)
        }
        
        service.save(idS: idS)
    }
    
    func isFavorite(filmID: String) -> Bool {
        idS.contains(filmID)
    }
    
    //MARK: - preview
    static var example: FavoritesViewModel {
        let vm = FavoritesViewModel(service: MockFavoriteStorage())
        vm.idS = ["2baf70d1-42bb-4437-b551-e5fed5a87abe"]
        
        return vm
    }
    
}
