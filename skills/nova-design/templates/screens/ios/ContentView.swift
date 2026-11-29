// ContentView.swift — sample screens in the Nova skill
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
                        Text("HAI AUTOMATION PLATFORM").font(NovaType.mono()).foregroundStyle(Color.brandMuted)
                        Text("Automate the work, keep the judgement.").font(NovaType.display(28))
                        Text("Nova runs routine operations with AI agents and hands every decision that matters back to you.").foregroundStyle(Color.brandInk2)
                        Button("Create automation") {}.buttonStyle(PrimaryButtonStyle()).padding(.top, 4)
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
            .navigationTitle("Nova")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                // The brand logo leads every screen: add the skill's logo SVG to Assets.xcassets as "BrandLogo" (Preserve Vector Data on)
                ToolbarItem(placement: .principal) { HStack(spacing: 8) { Image("BrandLogo").resizable().scaledToFit().frame(height: 22) } }
                ToolbarItem(placement: .topBarTrailing) { Button { } label: { Image(systemName: "plus") } }
            }
        }
    }
}
