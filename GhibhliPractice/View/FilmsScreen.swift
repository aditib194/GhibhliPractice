import SwiftUI

struct FilmsScreen: View {
    
    let filmsViewModel: FilmsViewModel
    let favoritesViewModel: FavoritesViewModel
    
    var body: some View {
        NavigationStack {
            Group {
                switch filmsViewModel.state {
                    case .idle:
                        Text("No Films yet")
                        
                    case .loading:
                        Text("Loading ...")
                    case .loaded(let films):
                        ListView(films: films,
                                     favoritesViewModel: favoritesViewModel)
                    case .error:
                        Text("error")
                }
            }
            .navigationTitle("Ghibli Movies")
        }
    }
}

//#Preview {
//    FilmsScreen(filmsViewModel: FilmsViewModel.example, favoritesViewModel: FavoritesViewModel.example)
//}
