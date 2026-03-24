//
//  ContentView.swift
//  ActivityTracker
//
//  Created by Kevin.Buhain.1m on 2026-03-24.
//
import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                
                NavigationLink("Start Tracking") {
                    TrackerView()
                }
                
                NavigationLink("View History") {
                    HistoryView()
                }
                
            }
            .navigationTitle("Activity Tracker")
        }
    }
}
