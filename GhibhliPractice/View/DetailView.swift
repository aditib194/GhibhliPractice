import SwiftUI

struct DetailView: View {
    
    let film: Film
    let favoritesViewModel: FavoritesViewModel
    
    @State var viewModel = FilmDetailViewModel()
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 7) {
                
                FilmImageView(urlPath: film.bannerImage)
                    .frame(height: 300)
                    .containerRelativeFrame(.horizontal)
                
                VStack(alignment: .leading, spacing: 10) {
                    Text(film.title)
                        .font(.title)
                        .fontWeight(.bold)
                    
                    Grid(alignment: .leading) {
                        Row(text: "Director: \(film.director)")
                        Row(text: "Producer: \(film.producer)")
                        Row(text: "Release Date: \(film.releaseYear)")
                        Row(text: "Running Time: \(film.duration) minutes")
                        Row(text: "Score: \(film.score)/100")
                    }
                    .padding(.vertical, 8)

                    Text(film.description)
                    
                    GroupBox {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Characters")
                                .font(.title)
                            
                            if case .loaded(let people) = viewModel.state {
                                ForEach(people) { person in
                                    
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text(person.name)
                                        
                                        HStack(spacing: 8) {
                                            Text("Gender: : \(person.gender)")
                                            Text("Age: \(person.age)")
                                            Spacer()
                                            Text("Eye Color: \(person.eyeColor)")
                                            Text("Hair: \(person.hairColor)")
                                        }
                                        .foregroundColor(.secondary)
                                        .font(.caption)
                                        .lineLimit(1)
                                        
                                    }
                                }
                            }
                        }
                    }
                }
                .padding()
            }
        }
        .toolbar {
            FavoriteButton(filmID: film.id,
                           favoritesViewModel: favoritesViewModel)
        }
        .task(id: film) {
            await viewModel.fetch(for: film)
        }
    }
}

struct Row: View {
    let text: String
    
    var body: some View {
        GridRow {
            Text(text)
        }
    }
}

#Preview {
    NavigationStack {
        DetailView(film: Film.example,
                         favoritesViewModel: FavoritesViewModel(service: MockFavoriteStorage()))
    }
}
