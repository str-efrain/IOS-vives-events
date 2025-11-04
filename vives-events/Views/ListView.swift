//
//  ListView.swift
//  vives-events
//
//  Created by Efrain Mouton on 03/11/2025.
//

import SwiftUI

struct ListView: View {
    @State var loading = true
    @State var selectedEvent: EventModel?
    @Environment(UurroosterDataStore.self) var uurroosterDataStore
    var body: some View {
        NavigationSplitView {
            if loading {
                ProgressView("Loading...")
            } else {
                Text("Uurroosster").font(.largeTitle)
                List(uurroosterDataStore.uurrooster, id: \.self, selection: $selectedEvent) { event in
                    Divider().opacity(0)
                    VStack(alignment: .leading){
                        Text("\(DateUtil.formatDateTime(date: event.startDateTime))").font(.title3)
                        Text("\(event.title)").lineLimit(4)
                    }
                }
            }
        } detail: {
            Text("Selecteer een evenement")
            if let selectedEvent = selectedEvent {
                DetailView(selectedEvent: selectedEvent)
            }
        }.task {
            await uurroosterDataStore.loadData()
            loading = false
        }
    }
}
