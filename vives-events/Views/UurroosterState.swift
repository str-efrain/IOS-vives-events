//
//  UurroosterState.swift
//  vives-events
//
//  Created by Efrain Mouton on 03/11/2025.
//

import Foundation
class UurroosterState{
    var uurrooster: [EventModel]
    
    init(){
    }
    
    func loadEvents() async -> Void {
        uurrooster = uurroosterDataStore.load()
    }
}
