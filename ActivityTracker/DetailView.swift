//
//  DetailView.swift
//  ActivityTracker
//
//  Created by Kevin.Buhain.1m on 2026-03-24.
//

import SwiftUI

struct DetailView: View {
    
    var activity: Activity
    
    var body: some View {
        VStack(spacing: 20) {
            
            Text("Latitude: \(activity.latitude)")
            Text("Longitude: \(activity.longitude)")
            Text("Date: \(activity.date ?? Date())")
            
        }
        .navigationTitle("Details")
    }
}
