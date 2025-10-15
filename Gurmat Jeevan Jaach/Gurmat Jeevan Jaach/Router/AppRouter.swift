//
//  AppRouter.swift
//  Gurmat Jeevan Jaach
//
//  Created by Surbhi on 13/10/25.
//

import Foundation
import SwiftUI

final class AppRouter: ObservableObject {


    enum MainFlow: Hashable {
      
        case addSamagam
    }

    enum Tab: Hashable {
        case home,audio, samagam, more
    }

    @Published var selectedTab: Tab = .home

    // Separate navigation paths for each tab
    @Published var homePath = NavigationPath()
    @Published var audioPath = NavigationPath()
    @Published var samagamPath = NavigationPath()
    @Published var morePath = NavigationPath()


    func goTo(_ destination: MainFlow) {
        switch selectedTab {
        case .home:
            homePath.append(destination)
        case .audio:
            audioPath.append(destination)
        case .samagam:
            samagamPath.append(destination)
        case .more:
            morePath.append(destination)
      
        }
    }

    func navigateBack() {
        switch selectedTab {
        case .home:
            if !homePath.isEmpty { homePath.removeLast() }
        case .audio:
            if !audioPath.isEmpty { audioPath.removeLast() }
        case .samagam:
            if !samagamPath.isEmpty { samagamPath.removeLast() }
        case .more:
            if !morePath.isEmpty { morePath.removeLast() }
        }
    }

    func navigateToRoot() {
        switch selectedTab {
        case .home:
            homePath.removeLast(homePath.count)
        case .audio:
            audioPath.removeLast(audioPath.count)
        case .samagam:
            samagamPath.removeLast(samagamPath.count)
        case .more:
            morePath.removeLast(morePath.count)
    
        }
    }
}
