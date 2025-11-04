//
//  vives_eventsApp.swift
//  vives-events
//
//  Created by Efrain Mouton on 03/11/2025.
//

import SwiftUI

@main
struct vives_eventsApp: App {
    @State var uurroosterDataStore = UurroosterDataStore()
    var body: some Scene {
        WindowGroup {
            ContentView().environment(uurroosterDataStore)
        }
    }
}
