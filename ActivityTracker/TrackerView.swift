//
//  TrackerView.swift
//  ActivityTracker
//
//  Created by Kevin.Buhain.1m on 2026-03-24.
//

import SwiftUI
import CoreData
import CoreLocation


struct TrackerView: View {
    
    @Environment(\.managedObjectContext) private var context
    
    @StateObject var locationManager = LocationManager()
    @StateObject var motionManager = MotionManager()
    
    var body: some View {
        VStack(spacing: 20) {
            
            Text("Latitude: \(locationManager.location?.coordinate.latitude ?? 0)")
            Text("Longitude: \(locationManager.location?.coordinate.longitude ?? 0)")
            Text("Acceleration X: \(motionManager.accelerationX)")
            
            Button("Save Activity") {
                if let loc = locationManager.location {
                    saveActivity(
                        context: context,
                        lat: loc.coordinate.latitude,
                        lng: loc.coordinate.longitude
                    )
                }
            }
            
        }
        .navigationTitle("Tracker")
    }
}
