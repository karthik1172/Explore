//
//  RouterAndDeeplink.swift
//  Explore
//
//  Created by Karthik Rashinkar on 27/06/26.
//

import Foundation
import SwiftUI
import Combine

enum Route: Hashable {
    case profile(userName: String)
    case settings
    case artical(id: Int)
}

@MainActor
final class AppRoute: ObservableObject {
    @Published var path: [Route] = []
    @Published var isShowingInvalidLinkAlert = false
    
    func open(url: URL) {
        guard let route = DeepLinkParser.route(url) else {
            isShowingInvalidLinkAlert = true
            return
        }
        
        path = [route]
    }
}

enum DeepLinkParser {
    static func route(_ url: URL) -> Route? {
        guard url.scheme?.lowercased() == "explore" else {
            return nil
        }
        // host + component
        let host = url.host?.lowercased()
        let component = url.pathComponents.filter { $0 != "/"}
        
        switch host {
        case "profil":
            guard let username = component.first, !username.isEmpty else { return nil }
            return .profile(userName: username)
            
        case "setting":
            return .settings
            
        case "artical":
            guard let rawID = component.first, let id = Int(rawID) else { return nil }
            return .artical(id: id)
            
            
        default:
            return nil
        }
    }
}
