//
//  HistoryView.swift
//  ActivityTracker
//
//  Created by Kevin.Buhain.1m on 2026-03-24.
//

import SwiftUI

struct HistoryView: View {
    
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \Activity.date, ascending: false)],
        animation: .default)
    
    private var activities: FetchedResults<Activity>
    
    var body: some View {
        List {
            ForEach(activities) { activity in
                
                NavigationLink {
                    DetailView(activity: activity)
                } label: {
                    VStack(alignment: .leading) {
                        Text("Lat: \(activity.latitude)")
                        Text("Date: \(activity.date ?? Date())")
                    }
                }
            }
        }
        .navigationTitle("History")
    }
}
