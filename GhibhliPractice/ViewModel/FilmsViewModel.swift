import Foundation
import Observation

@Observable
class FilmsViewModel {
    
    var state: LoadingState<[Film]> = .idle
    
    let service: GhibliService
    
    init(service: GhibliService = DefaultGhibliService()) {
        self.service = service
    }
    
    func fetch() async {
        guard !state.isLoading || state == .error else { return }
        
        state = .loading
        
        do {
            let films = try await service.fetchFilms()
            self.state = .loaded(films)
        } catch {
            self.state = .error
        }
    }
    
//    // MARK: - Preview
//    
//        static var example: FilmsViewModel {
//            let vm = FilmsViewModel(service: MockGhibliService())
//            vm.state = .loaded([Film.example, Film.exampleFavorite])
//            return vm
//        }
    
}
