//
//  ContentView.swift
//  Explore
//
//  Created by Karthik Rashinkar on 27/06/26.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var router: AppRoute = .init()
    var body: some View {
        NavigationStack(path: $router.path) {
            List {
                NavigationLink(value: Route.profile(userName: "karthik")) {
                    Label("Karthik's profile", systemImage: "person.crop.circle")
                }
                
                NavigationLink(value: Route.artical(id: 24)) {
                    Label("Article 42", systemImage: "doc.text")
                }
                
                NavigationLink(value: Route.settings) {
                    Label("Settings", systemImage: "gear")
                }
            }
            .navigationTitle("Explore")
            .navigationDestination(for: Route.self) { route in
                destination(for: route)
            }
            .onOpenURL { url in
                router.open(url: url)
            }
            .alert("Unsupported link", isPresented: $router.isShowingInvalidLinkAlert) {
                Button("OK", role: .cancel) { }
            } message: {
                Text("The URL does not map to a route in this app.")
            }
        }
    }
    // explore://profile/karthik
    @ViewBuilder
    private func destination(for route: Route) -> some View {
        switch route {
        case .profile(let username):
            DetailView(
                icon: "person.crop.circle.fill",
                title: "@\(username)",
                message: "Opened the profile route"
            )
        case .artical(let id):
            DetailView(
                icon: "doc.text.fill",
                title: "Article \(id)",
                message: "Opened the article route"
            )
        case .settings:
            DetailView(
                icon: "gearshape.fill",
                title: "Settings",
                message: "Opened the settings route"
            )
        }
    }
}

private struct DetailView: View {
    let icon: String
    let title: String
    let message: String

    var body: some View {
        ContentUnavailableView(
            title,
            systemImage: icon,
            description: Text(message)
        )
        .navigationTitle(title)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    ContentView()
}
