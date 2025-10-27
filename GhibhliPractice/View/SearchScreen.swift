import SwiftUI

struct SearchScreen: View {
    
    @State var searchTerm: String = ""
    @State var searchViewModel: SearchFilmsViewModel
    let favoritesViewModel: FavoritesViewModel
    
    init(favoritesViewModel: FavoritesViewModel,
         service: DefaultGhibliService = DefaultGhibliService()) {
        self.favoritesViewModel = favoritesViewModel
        self.searchViewModel = SearchFilmsViewModel(service: service)
    }
    
    var body: some View {
        NavigationStack {
            VStack {
                switch searchViewModel.state {
                    case .idle:
                        Text("Your search results will be shown here.")
                    case .loading:
                        ProgressView()
                    case .error:
                        Text("error")
                    case .loaded(let films):
                    ListView(films: films,
                                     favoritesViewModel: favoritesViewModel)
                }
            }
            .navigationTitle("Search Ghibli Movies")
            .searchable(text: $searchTerm)
            .task(id: searchTerm) {
                await searchViewModel.fetch(searchTerm: searchTerm)
            }
        }
    }
}

#Preview {
    SearchScreen(favoritesViewModel: FavoritesViewModel(service: MockFavoriteStorage()))
}
