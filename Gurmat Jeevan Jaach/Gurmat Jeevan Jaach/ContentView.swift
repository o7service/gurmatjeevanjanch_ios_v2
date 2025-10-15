//
//  ContentView.swift
//  Gurmat Jeevan Jaach
//
//  Created by Surbhi on 13/10/25.
//

import SwiftUI
import CoreData

struct ContentView: View {
    @StateObject private var router = AppRouter()

    var body: some View {
     
        MainView()
            .environmentObject(router)
    }

}



#Preview {
    ContentView()
}
