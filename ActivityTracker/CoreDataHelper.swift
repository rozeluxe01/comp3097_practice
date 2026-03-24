//
//  CoreDataHelper.swift
//  ActivityTracker
//
//  Created by Kevin.Buhain.1m on 2026-03-24.
//

import CoreData

func saveActivity(context: NSManagedObjectContext,
                  lat: Double,
                  lng: Double) {
    
    let newActivity = Activity(context: context)
    
    newActivity.id = UUID()
    newActivity.date = Date()
    newActivity.latitude = lat
    newActivity.longitude = lng
    
    do {
        try context.save()
    } catch {
        print("Error saving: \(error)")
    }
}
