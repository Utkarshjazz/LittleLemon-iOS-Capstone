import SwiftUI
import CoreData

struct HomeView: View {
    @ObservedObject var store: ProfileStore
    @Environment(\.managedObjectContext) private var context
    @State private var search = ""
    @State private var category = "All"
    let categories = ["All", "Starters", "Mains", "Desserts"]
    @FetchRequest(sortDescriptors: [NSSortDescriptor(keyPath: \Dish.title, ascending: true)]) private var dishes: FetchedResults<Dish>

    var filtered: [Dish] { dishes.filter { (category == "All" || $0.category == category) && (search.isEmpty || ($0.title ?? "").localizedCaseInsensitiveContains(search)) } }

    var body: some View {
        ScrollView { VStack(alignment: .leading, spacing: 18) {
            HStack { Text("Little Lemon").font(.title.bold()); Spacer(); NavigationLink { ProfileView(store: store) } label: { Image(systemName: "person.crop.circle").font(.title2) } }
            VStack(alignment: .leading, spacing: 10) { Text("Little Lemon").font(.largeTitle.bold()); Text("We are a family-owned Mediterranean restaurant serving fresh, flavorful dishes inspired by our travels."); TextField("Search menu", text: $search).textFieldStyle(.roundedBorder).overlay(alignment: .trailing) { Image(systemName: "magnifyingglass").padding() } }.padding().background(.yellow.opacity(0.25)).clipShape(RoundedRectangle(cornerRadius: 16))
            Text("ORDER FOR DELIVERY").font(.headline)
            ScrollView(.horizontal, showsIndicators: false) { HStack { ForEach(categories, id: \.self) { item in Button(item) { category = item }.buttonStyle(.borderedProminent).tint(category == item ? .orange : .gray) } } }
            Text("Menu").font(.title2.bold())
            ForEach(filtered, id: \.objectID) { dish in MenuRow(dish: dish) }
        }.padding() }.navigationBarBackButtonHidden(true)
    }
}

struct MenuRow: View {
    @ObservedObject var dish: Dish
    var body: some View { HStack(spacing: 14) { VStack(alignment: .leading, spacing: 5) { Text(dish.title ?? "").font(.headline); Text(dish.descriptionText ?? "").font(.subheadline).foregroundStyle(.secondary).lineLimit(2); Text(String(format: "$%.2f", dish.price)).font(.subheadline.bold()) }; Spacer(); Image(systemName: "fork.knife").frame(width: 80, height: 70).background(.gray.opacity(0.15)).clipShape(RoundedRectangle(cornerRadius: 10)) } }
}
