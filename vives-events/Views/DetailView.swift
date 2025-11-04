//
//  DetailView.swift
//  vives-events
//
//  Created by Efrain Mouton on 04/11/2025.
//

import SwiftUI

struct DetailView: View {
    var selectedEvent: EventModel
    var body: some View {
        VStack{
            Text("Uurrooster detail").font(.largeTitle)
            VStack{
                Text("\(selectedEvent.title)")
            }.frame(width: 300, height: 100).background(.tint).cornerRadius(15).foregroundStyle(.white)
            Divider()
            Text("\(selectedEvent.location)")
            Grid{
                GridRow {
                    Text("Start\t\t\t\(DateUtil.formatDateTime(date: selectedEvent.startDateTime))")
                }
                GridRow{
                    Text("Einde\t\t\t\(DateUtil.formatDateTime(date: selectedEvent.endDateTime))")
                }
            }
            Spacer()
        }
    }
}


