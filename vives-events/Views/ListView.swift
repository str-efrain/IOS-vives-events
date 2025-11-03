//
//  ListView.swift
//  vives-events
//
//  Created by Efrain Mouton on 03/11/2025.
//

import SwiftUI

struct ListView: View {
    var loading = true
    var body: some View
        NavigationSplitView {
            if loading {
                Text("Loading...")
            } else {
                List(UurroosterState.uurrooster, id: \.self, selection: $selectedEvent) { event in
                    Divider().opacity(0)
                    VStack{
                        
                }
            }
        } detail: {
            <#code#>
        }.Task{
            await UurroosterState.load
            loading = false
        }

    }
}

#Preview {
    ListView()
}
