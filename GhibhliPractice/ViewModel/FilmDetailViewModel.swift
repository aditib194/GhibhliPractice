import Foundation
import Observation

@Observable
class FilmDetailViewModel {
    
    var state: LoadingState<[Person]> = .idle
    
    let service: GhibliService
    
    init(service: GhibliService = DefaultGhibliService()) {
        self.service = service
    }
    
    func fetch(for film: Film) async {
        guard !state.isLoading else { return }
        
        state = .loading
        
        var loadedPeople: [Person] = []
    
        do {
            try await withThrowingTaskGroup(of: Person.self) { group in
                
                for person in film.people {
                    group.addTask {
                        try await self.service.fetchPerson(from: person)
                    }
                }
                
                // collect results as they complete
                for try await person in group {
                    loadedPeople.append(person)
                }
            }
            
            state = .loaded(loadedPeople)
            
            
        } catch {
            self.state = .error
        }
    }
}

//import Playgrounds
//
//#Playground {
//    let service = MockGhibliService()
//    let vm = FilmDetailViewModel(service: service)
//    
//    let film = service.fetchFilm()
//    await vm.fetch(for: film)
//    
//    switch vm.state {
//        case .loading: print("loading")
//        case .idle: print("idle")
//        case .loaded(let people):
//            for person in people {
//                print(person)
//            }
//        case .error(let error): print(error)
//    }
//    
//}
