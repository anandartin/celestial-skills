// ContentView.swift — sample screens in the Kiln Studio skill
import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            HomeView().tabItem { Label("Home", systemImage: "house") }
            Text("Search").tabItem { Label("Search", systemImage: "magnifyingglass") }
            Text("Inbox").tabItem { Label("Inbox", systemImage: "tray") }
            Text("Profile").tabItem { Label("Profile", systemImage: "person") }
        }
        .tint(Color.brandAccent)
    }
}

struct HomeView: View {
    var body: some View {
        NavigationStack {
            List {
                Section {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("001 / STUDIO").font(KilnStudioType.mono()).foregroundStyle(Color.brandMuted)
                        Text("Identities built to be used.").font(KilnStudioType.display(28))
                        Text("We design brands, websites and digital products for companies that would rather be clear than loud.").foregroundStyle(Color.brandInk2)
                        Button("Start a project") {}.buttonStyle(PrimaryButtonStyle()).padding(.top, 4)
                    }
                    .padding(.vertical, 8)
                    .listRowBackground(Color.brandSurface)
                }
                Section("Recent") {
                    ForEach(["Northwind Traders", "Acme Corp", "Globex"], id: \.self) { name in
                        HStack { Text(name); Spacer(); Text("Active").font(.caption).foregroundStyle(Color.brandOnAccent).padding(.horizontal, 8).padding(.vertical, 3).background(Color.brandAccent, in: Capsule()) }
                    }
                }
            }
            .scrollContentBackground(.hidden)
            .background(Color.brandBackground)
            .navigationTitle("Kiln Studio")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                // The brand logo leads every screen: add the skill's logo SVG to Assets.xcassets as "BrandLogo" (Preserve Vector Data on)
                ToolbarItem(placement: .principal) { HStack(spacing: 8) { Image("BrandLogo").resizable().scaledToFit().frame(height: 22); Text("Kiln Studio").font(KilnStudioType.display(17)) } }
                ToolbarItem(placement: .topBarTrailing) { Button { } label: { Image(systemName: "plus") } }
            }
        }
    }
}
