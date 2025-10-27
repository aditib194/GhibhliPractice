import SwiftUI

struct FavoritesScreen: View {
    
    let filmsViewModel: FilmsViewModel
    let favoritesViewModel: FavoritesViewModel
    
    var films: [Film] {
       let favorites = favoritesViewModel.idS
        switch filmsViewModel.state {
            case .loaded(let films):
                return films.filter { favorites.contains($0.id) }
            default: return []
        }
    }
    
    var body: some View {
        NavigationStack {
            Group {
                if films.isEmpty {
                    Text("No Favorites yet")
                } else {
                    ListView(films: films,
                                 favoritesViewModel: favoritesViewModel)
                }
            }
            .navigationTitle("Favorites")
        }
    }
}

//#Preview {
//    FavoritesScreen(filmsViewModel: FilmsViewModel.example,
//                    favoritesViewModel: FavoritesViewModel.example)
//}
